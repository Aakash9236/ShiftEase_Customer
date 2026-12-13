import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'app/router.dart';
import 'features/bookings/data/customer_bookings_repository.dart';
import 'features/catalog/data/catalog_repository.dart';
import 'features/home/bloc/customer_cubits.dart';
import 'features/notifications/data/notifications_reviews_repository.dart';
import 'features/payments/data/customer_payments_repository.dart';
import 'features/profile/data/customer_profile_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CustomerApp());
}

class CustomerApp extends StatefulWidget {
  const CustomerApp({
    super.key,
    this.useGoogleFonts = true,
    this.services,
    this.authBlocOverride,
  });

  final bool useGoogleFonts;
  final CoreServices? services;
  final AuthBloc? authBlocOverride;

  @override
  State<CustomerApp> createState() => _CustomerAppState();
}

class _CustomerAppState extends State<CustomerApp> {
  late final CoreServices _services;
  late final bool _ownsServices;
  late final AuthBloc _authBloc;
  late final bool _ownsAuthBloc;
  late final ThemeCubit _themeCubit;
  late final SocketCubit _socketCubit;
  late final CustomerNavCubit _navCubit;
  late final CatalogRepository _catalogRepo;
  late final CustomerBookingsRepository _bookingsRepo;
  late final CustomerPaymentsRepository _paymentsRepo;
  late final CustomerProfileRepository _profileRepo;
  late final NotificationsReviewsRepository _notificationsRepo;
  late final HomeCatalogCubit _homeCatalogCubit;
  late final BookingsListCubit _bookingsListCubit;
  late final NotificationsCubit _notificationsCubit;
  late final CustomerProfileCubit _profileCubit;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _ownsServices = widget.services == null;
    _services = widget.services ?? CoreServices();
    _ownsAuthBloc = widget.authBlocOverride == null;
    _authBloc = widget.authBlocOverride ??
        AuthBloc(
          storage: _services.storage,
          authRepo: _services.authRepository,
          socketService: _services.socketService,
          sessionExpiredStream: _services.sessionExpiredStream,
        );
    _themeCubit = ThemeCubit(_services.storage);
    _socketCubit = SocketCubit(_services.socketService);
    _navCubit = CustomerNavCubit();

    _catalogRepo = CatalogRepository(_services.apiClient);
    _bookingsRepo = CustomerBookingsRepository(_services.apiClient);
    _paymentsRepo = CustomerPaymentsRepository(_services.apiClient);
    _profileRepo = CustomerProfileRepository(_services.apiClient);
    _notificationsRepo = NotificationsReviewsRepository(_services.apiClient);

    _homeCatalogCubit = HomeCatalogCubit(
      locationsRepo: _services.locationsRepository,
      catalogRepo: _catalogRepo,
      bookingsRepo: _bookingsRepo,
    );
    _bookingsListCubit = BookingsListCubit(_bookingsRepo);
    _notificationsCubit = NotificationsCubit(_notificationsRepo);
    _profileCubit = CustomerProfileCubit(
      profileRepo: _profileRepo,
      locationsRepo: _services.locationsRepository,
    );

    _router = createCustomerRouter(_authBloc);
  }

  @override
  void dispose() {
    _router.dispose();
    _homeCatalogCubit.close();
    _bookingsListCubit.close();
    _notificationsCubit.close();
    _profileCubit.close();
    _navCubit.close();
    _socketCubit.close();
    _themeCubit.close();
    if (_ownsAuthBloc) _authBloc.close();
    if (_ownsServices) _services.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoreServices>.value(value: _services),
        RepositoryProvider<CatalogRepository>.value(value: _catalogRepo),
        RepositoryProvider<CustomerBookingsRepository>.value(value: _bookingsRepo),
        RepositoryProvider<CustomerPaymentsRepository>.value(value: _paymentsRepo),
        RepositoryProvider<CustomerProfileRepository>.value(value: _profileRepo),
        RepositoryProvider<NotificationsReviewsRepository>.value(value: _notificationsRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>.value(value: _authBloc),
          BlocProvider<ThemeCubit>.value(value: _themeCubit),
          BlocProvider<SocketCubit>.value(value: _socketCubit),
          BlocProvider<CustomerNavCubit>.value(value: _navCubit),
          BlocProvider<HomeCatalogCubit>.value(value: _homeCatalogCubit),
          BlocProvider<BookingsListCubit>.value(value: _bookingsListCubit),
          BlocProvider<NotificationsCubit>.value(value: _notificationsCubit),
          BlocProvider<CustomerProfileCubit>.value(value: _profileCubit),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'Service & Shift Customer',
              debugShowCheckedModeBanner: false,
              scaffoldMessengerKey: AppFeedback.messengerKey,
              theme: AppTheme.light(useGoogleFonts: widget.useGoogleFonts),
              darkTheme: AppTheme.dark(useGoogleFonts: widget.useGoogleFonts),
              themeMode: themeMode,
              routerConfig: _router,
            );
          },
        ),
      ),
    );
  }
}
