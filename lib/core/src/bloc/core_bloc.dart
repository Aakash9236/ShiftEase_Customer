import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../config/app_env.dart';
import '../models/auth_models.dart';
import '../network/dio_client.dart';
import '../network/token_storage.dart';
import '../realtime/socket_service.dart';
import '../repositories/auth_repository.dart';
import '../repositories/locations_repository.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

/// Immutable authentication & active-role session state for [AuthBloc].
class AuthSessionState extends Equatable {
  const AuthSessionState({
    required this.status,
    this.user,
    this.activeRole,
    this.isNewUser = false,
  });

  const AuthSessionState.unknown()
      : status = AuthStatus.unknown,
        user = null,
        activeRole = null,
        isNewUser = false;

  const AuthSessionState.unauthenticated()
      : status = AuthStatus.unauthenticated,
        user = null,
        activeRole = null,
        isNewUser = false;

  const AuthSessionState.authenticated({
    required AuthUser this.user,
    required String this.activeRole,
    this.isNewUser = false,
  }) : status = AuthStatus.authenticated;

  final AuthStatus status;
  final AuthUser? user;
  final String? activeRole;
  final bool isNewUser;

  bool get isAuthenticated => status == AuthStatus.authenticated && user != null;
  bool get isAdmin =>
      user?.roles.any((r) => r == 'ADMIN' || r == 'SUPER_ADMIN') ?? false;
  bool get isSuperAdmin => user?.roles.contains('SUPER_ADMIN') ?? false;

  AuthSessionState copyWith({
    AuthStatus? status,
    AuthUser? user,
    String? activeRole,
    bool? isNewUser,
  }) {
    return AuthSessionState(
      status: status ?? this.status,
      user: user ?? this.user,
      activeRole: activeRole ?? this.activeRole,
      isNewUser: isNewUser ?? this.isNewUser,
    );
  }

  @override
  List<Object?> get props => [status, user, activeRole, isNewUser];
}

/// Shared service container injected at app root via [RepositoryProvider].
class CoreServices {
  CoreServices({
    TokenStorage? storage,
    ApiClient? apiClient,
    SocketService? socketService,
    AuthRepository? authRepository,
    LocationsRepository? locationsRepository,
  }) : storage = storage ?? SecureTokenStorage() {
    this.apiClient = apiClient ??
        ApiClient(
          tokenStorage: this.storage,
          onSessionExpired: () {
            if (!_sessionExpiredController.isClosed) {
              _sessionExpiredController.add(null);
            }
          },
        );
    this.socketService = socketService ?? SocketService(tokenStorage: this.storage);
    this.authRepository = authRepository ?? AuthRepository(this.apiClient);
    this.locationsRepository = locationsRepository ?? LocationsRepository(this.apiClient);
  }

  final TokenStorage storage;
  late final ApiClient apiClient;
  late final SocketService socketService;
  late final AuthRepository authRepository;
  late final LocationsRepository locationsRepository;

  final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  Stream<void> get sessionExpiredStream => _sessionExpiredController.stream;

  void dispose() {
    socketService.dispose();
    if (!_sessionExpiredController.isClosed) {
      _sessionExpiredController.close();
    }
  }
}

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class AuthInitializeRequested extends AuthEvent {
  const AuthInitializeRequested();
}

final class AuthRefreshMeRequested extends AuthEvent {
  const AuthRefreshMeRequested();
}

final class AuthOnboardingCompleted extends AuthEvent {
  const AuthOnboardingCompleted();
}

final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested({this.allDevices = false});

  final bool allDevices;

  @override
  List<Object?> get props => [allDevices];
}

final class AuthForceSignedOut extends AuthEvent {
  const AuthForceSignedOut();
}

/// Handles app session hydration, OTP sign-in, role switching, and logout using BLoC.
class AuthBloc extends Bloc<AuthEvent, AuthSessionState> {
  AuthBloc({
    required TokenStorage storage,
    required AuthRepository authRepo,
    required SocketService socketService,
    Stream<void>? sessionExpiredStream,
  })  : _storage = storage,
        _authRepo = authRepo,
        _socket = socketService,
        super(const AuthSessionState.unknown()) {
    on<AuthInitializeRequested>(_onInitialize);
    on<AuthRefreshMeRequested>(_onRefreshMe);
    on<AuthOnboardingCompleted>(_onOnboardingCompleted);
    on<AuthLogoutRequested>(_onLogout);
    on<AuthForceSignedOut>(_onForceSignOut);

    if (sessionExpiredStream != null) {
      _expiredSub = sessionExpiredStream.listen((_) {
        add(const AuthForceSignedOut());
      });
    }
  }

  final TokenStorage _storage;
  final AuthRepository _authRepo;
  final SocketService _socket;
  StreamSubscription<void>? _expiredSub;

  Future<void> _onInitialize(
    AuthInitializeRequested event,
    Emitter<AuthSessionState> emit,
  ) async {
    final savedUrl = await _storage.getCustomServerUrl();
    await AppEnv.resolveReachableHost(savedCustomUrl: savedUrl);

    final token = await _storage.getAccessToken();
    if (token == null || token.isEmpty) {
      emit(const AuthSessionState.unauthenticated());
      return;
    }

    try {
      final me = await _authRepo.getMe();
      final role = me.activeRole ??
          (await _storage.getActiveRole()) ??
          (me.roles.isNotEmpty ? me.roles.first : 'CUSTOMER');

      await _storage.saveSession(
        accessToken: token,
        activeRole: role,
        userJson: me.toJson(),
      );

      emit(AuthSessionState.authenticated(user: me, activeRole: role));
      await _socket.connect();
    } catch (_) {
      final cached = await _storage.getCachedUser();
      final cachedRole = await _storage.getActiveRole();
      if (cached != null) {
        try {
          final user = AuthUser.fromJson(cached);
          emit(
            AuthSessionState.authenticated(
              user: user,
              activeRole: cachedRole ?? user.activeRole ?? 'CUSTOMER',
            ),
          );
          unawaited(_socket.connect());
          return;
        } catch (_) {}
      }
      await _storage.clearSession();
      emit(const AuthSessionState.unauthenticated());
    }
  }

  Future<void> _onRefreshMe(
    AuthRefreshMeRequested event,
    Emitter<AuthSessionState> emit,
  ) async {
    try {
      final me = await _authRepo.getMe();
      final active = me.activeRole ?? state.activeRole ?? 'CUSTOMER';
      await _storage.saveSession(
        accessToken: (await _storage.getAccessToken()) ?? '',
        activeRole: active,
        userJson: me.toJson(),
      );
      emit(
        AuthSessionState.authenticated(
          user: me,
          activeRole: active,
          isNewUser: false,
        ),
      );
    } catch (_) {}
  }

  void _onOnboardingCompleted(
    AuthOnboardingCompleted event,
    Emitter<AuthSessionState> emit,
  ) {
    if (state.isAuthenticated && state.isNewUser) {
      emit(state.copyWith(isNewUser: false));
    }
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthSessionState> emit,
  ) async {
    try {
      if (event.allDevices) {
        await _authRepo.logoutAll();
      } else {
        await _authRepo.logout();
      }
    } catch (_) {
      // Clear local session regardless of server logout errors.
    }
    _socket.disconnect();
    await _storage.clearSession();
    emit(const AuthSessionState.unauthenticated());
  }

  Future<void> _onForceSignOut(
    AuthForceSignedOut event,
    Emitter<AuthSessionState> emit,
  ) async {
    _socket.disconnect();
    await _storage.clearSession();
    emit(const AuthSessionState.unauthenticated());
  }

  /// Convenience methods wrapping initialization, OTP sign-in, and role switching.
  void initialize() => add(const AuthInitializeRequested());
  void completeOnboarding() => add(const AuthOnboardingCompleted());
  Future<void> refreshMe() async {
    final me = await _authRepo.getMe();
    final active = me.activeRole ?? state.activeRole ?? 'CUSTOMER';
    await _storage.saveSession(
      accessToken: (await _storage.getAccessToken()) ?? '',
      activeRole: active,
      userJson: me.toJson(),
    );
    // ignore: invalid_use_of_visible_for_testing_member
    emit(AuthSessionState.authenticated(user: me, activeRole: active, isNewUser: false));
  }

  Future<void> logout({bool allDevices = false}) async {
    add(AuthLogoutRequested(allDevices: allDevices));
  }

  void forceSignOut() => add(const AuthForceSignedOut());

  Future<OtpVerifyResult> verifyOtp({
    required String mobileNumber,
    required String otp,
    String? preferredRole,
    List<String>? preferredRoles,
  }) async {
    final result = await _authRepo.verifyOtp(mobileNumber: mobileNumber, otp: otp);
    var activeUser = result.user;
    var activeRole = activeUser.activeRole ??
        (activeUser.roles.isNotEmpty ? activeUser.roles.first : 'CUSTOMER');

    await _storage.saveSession(
      accessToken: result.tokens.accessToken,
      refreshToken: result.tokens.refreshToken,
      activeRole: activeRole,
      userJson: activeUser.toJson(),
    );

    final candidates = <String>[
      ?preferredRole,
      if (preferredRoles != null) ...preferredRoles,
    ];
    final targetRole = candidates.where(activeUser.roles.contains).firstOrNull;

    if (targetRole != null && targetRole != activeRole) {
      try {
        final switched = await _authRepo.switchRole(targetRole);
        await _storage.saveAccessTokenAndRole(
          accessToken: switched.tokens.accessToken,
          activeRole: switched.activeRole,
        );
        final updatedMe = await _authRepo.getMe();
        activeUser = updatedMe;
        activeRole = switched.activeRole;
        await _storage.saveSession(
          accessToken: switched.tokens.accessToken,
          activeRole: activeRole,
          userJson: activeUser.toJson(),
        );
      } catch (_) {
        // Keep the verified OTP session even if optional role switch fails.
      }
    }

    // ignore: invalid_use_of_visible_for_testing_member
    emit(
      AuthSessionState.authenticated(
        user: activeUser,
        activeRole: activeRole,
        isNewUser: result.isNewUser,
      ),
    );
    await _socket.reconnectWithLatestToken();
    return result;
  }

  Future<SwitchRoleResult> switchRole(String targetRole) async {
    final res = await _authRepo.switchRole(targetRole);
    await _storage.saveAccessTokenAndRole(
      accessToken: res.tokens.accessToken,
      activeRole: res.activeRole,
    );

    final updatedMe = await _authRepo.getMe();
    await _storage.saveSession(
      accessToken: res.tokens.accessToken,
      activeRole: res.activeRole,
      userJson: updatedMe.toJson(),
    );

    // ignore: invalid_use_of_visible_for_testing_member
    emit(AuthSessionState.authenticated(user: updatedMe, activeRole: res.activeRole));
    await _socket.reconnectWithLatestToken();
    return res;
  }

  @override
  Future<void> close() async {
    await _expiredSub?.cancel();
    return super.close();
  }
}

/// Manages Light / Dark / System theme persistence via [TokenStorage].
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._storage) : super(ThemeMode.system) {
    _load();
  }

  final TokenStorage _storage;

  Future<void> _load() async {
    final mode = await _storage.getThemeMode();
    if (!isClosed) emit(mode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(mode);
    await _storage.setThemeMode(mode);
  }
}

/// Exposes real-time Socket.IO connection state as a clean Cubit for widgets.
class SocketCubit extends Cubit<RealtimeConnectionState> {
  SocketCubit(SocketService socket) : super(socket.currentState) {
    _sub = socket.connectionStream.listen((state) {
      if (!isClosed) emit(state);
    });
  }

  late final StreamSubscription<RealtimeConnectionState> _sub;

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}

/// Bridges any BLoC stream to [ChangeNotifier] so GoRouter [refreshListenable] updates cleanly.
class BlocListenable extends ChangeNotifier {
  BlocListenable(Stream<dynamic> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
