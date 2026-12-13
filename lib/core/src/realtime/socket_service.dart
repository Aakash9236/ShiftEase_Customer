import 'dart:async';

import 'package:socket_io_client/socket_io_client.dart' as io;

import '../config/app_env.dart';
import '../network/token_storage.dart';

/// Connection state exposed to UI offline/realtime indicators.
enum RealtimeConnectionState {
  disconnected,
  connecting,
  connected,
  reconnecting,
}

class SocketBookingStatusEvent {
  const SocketBookingStatusEvent({
    required this.bookingId,
    required this.bookingStatus,
    this.partnerId,
    this.workerId,
  });

  final String bookingId;
  final String bookingStatus;
  final String? partnerId;
  final String? workerId;

  factory SocketBookingStatusEvent.fromJson(Map<String, dynamic> json) {
    return SocketBookingStatusEvent(
      bookingId: (json['bookingId'] ?? '').toString(),
      bookingStatus: (json['bookingStatus'] ?? '').toString(),
      partnerId: json['partnerId']?.toString(),
      workerId: json['workerId']?.toString(),
    );
  }
}

class SocketBookingLocationEvent {
  const SocketBookingLocationEvent({
    required this.partnerId,
    required this.latitude,
    required this.longitude,
    required this.recordedAt,
    this.heading,
    this.speedKph,
    this.batteryPercentage,
    this.bookingId,
  });

  final String partnerId;
  final double latitude;
  final double longitude;
  final double? heading;
  final double? speedKph;
  final int? batteryPercentage;
  final String? bookingId;
  final String recordedAt;

  factory SocketBookingLocationEvent.fromJson(Map<String, dynamic> json) {
    return SocketBookingLocationEvent(
      partnerId: (json['partnerId'] ?? '').toString(),
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0,
      heading: (json['heading'] as num?)?.toDouble(),
      speedKph: (json['speedKph'] as num?)?.toDouble(),
      batteryPercentage: (json['batteryPercentage'] as num?)?.toInt(),
      bookingId: json['bookingId']?.toString(),
      recordedAt: (json['recordedAt'] ?? '').toString(),
    );
  }
}

class SocketDispatchOfferEvent {
  const SocketDispatchOfferEvent({
    required this.assignmentId,
    required this.bookingId,
    required this.bookingNumber,
  });

  final String assignmentId;
  final String bookingId;
  final String bookingNumber;

  factory SocketDispatchOfferEvent.fromJson(Map<String, dynamic> json) {
    return SocketDispatchOfferEvent(
      assignmentId: (json['assignmentId'] ?? '').toString(),
      bookingId: (json['bookingId'] ?? '').toString(),
      bookingNumber: (json['bookingNumber'] ?? '').toString(),
    );
  }
}

/// Real-time Socket.IO client aligned 1:1 with `src/modules/tracking/socket.gateway.ts`.
/// Supports automatic reconnect, room re-subscription (`booking:join`), queued offline emits, and typed streams.
class SocketService {
  SocketService({
    required TokenStorage tokenStorage,
    String? socketUrl,
  })  : _tokenStorage = tokenStorage,
        _explicitSocketUrl = socketUrl;

  final TokenStorage _tokenStorage;
  final String? _explicitSocketUrl;

  io.Socket? _socket;
  String? _activeSocketUrl;
  final Set<String> _joinedBookingRooms = <String>{};
  final List<({String event, Map<String, dynamic> payload})> _pendingQueue = [];

  final _connectionCtrl = StreamController<RealtimeConnectionState>.broadcast();
  final _bookingStatusCtrl = StreamController<SocketBookingStatusEvent>.broadcast();
  final _bookingLocationCtrl = StreamController<SocketBookingLocationEvent>.broadcast();
  final _dispatchOfferCtrl = StreamController<SocketDispatchOfferEvent>.broadcast();

  RealtimeConnectionState _currentState = RealtimeConnectionState.disconnected;

  RealtimeConnectionState get currentState => _currentState;
  Stream<RealtimeConnectionState> get connectionStream => _connectionCtrl.stream;
  Stream<SocketBookingStatusEvent> get bookingStatusStream => _bookingStatusCtrl.stream;
  Stream<SocketBookingLocationEvent> get bookingLocationStream => _bookingLocationCtrl.stream;
  Stream<SocketDispatchOfferEvent> get dispatchOfferStream => _dispatchOfferCtrl.stream;

  void _setState(RealtimeConnectionState next) {
    _currentState = next;
    if (!_connectionCtrl.isClosed) {
      _connectionCtrl.add(next);
    }
  }

  /// Connects using the stored JWT access token via `handshake.auth.token`.
  Future<void> connect() async {
    final token = await _tokenStorage.getAccessToken();
    if (token == null || token.isEmpty) {
      _setState(RealtimeConnectionState.disconnected);
      return;
    }

    final targetUrl = _explicitSocketUrl ?? AppEnv.socketBaseUrl;
    if (_socket != null && _activeSocketUrl != targetUrl) {
      disconnect();
    }

    if (_socket != null) {
      if (_socket!.connected) return;
      _socket!.auth = {'token': token};
      _setState(RealtimeConnectionState.reconnecting);
      _socket!.connect();
      return;
    }

    _setState(RealtimeConnectionState.connecting);

    final socket = io.io(
      targetUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setPath('/socket.io')
          .setAuth({'token': token})
          .enableAutoConnect()
          .enableReconnection()
          .setReconnectionDelay(1500)
          .setReconnectionDelayMax(10000)
          .build(),
    );

    socket.onConnect((_) {
      _setState(RealtimeConnectionState.connected);
      _rejoinRoomsAndFlushQueue();
    });

    socket.onReconnectAttempt((_) {
      _setState(RealtimeConnectionState.reconnecting);
    });

    socket.onDisconnect((_) {
      _setState(RealtimeConnectionState.disconnected);
    });

    socket.onConnectError((_) {
      _setState(RealtimeConnectionState.disconnected);
    });

    socket.on('booking:status', (raw) {
      if (raw is Map) {
        _bookingStatusCtrl.add(
          SocketBookingStatusEvent.fromJson(Map<String, dynamic>.from(raw)),
        );
      }
    });

    socket.on('booking:location', (raw) {
      if (raw is Map) {
        _bookingLocationCtrl.add(
          SocketBookingLocationEvent.fromJson(Map<String, dynamic>.from(raw)),
        );
      }
    });

    socket.on('dispatch:offer', (raw) {
      if (raw is Map) {
        _dispatchOfferCtrl.add(
          SocketDispatchOfferEvent.fromJson(Map<String, dynamic>.from(raw)),
        );
      }
    });

    _activeSocketUrl = targetUrl;
    _socket = socket;
  }

  /// Refreshes socket auth token after role switch or token refresh and reconnects if active.
  Future<void> reconnectWithLatestToken() async {
    disconnect();
    await connect();
  }

  Future<bool> joinBookingRoom(String bookingId) async {
    _joinedBookingRooms.add(bookingId);
    final s = _socket;
    if (s == null || !s.connected) {
      return false;
    }
    final completer = Completer<bool>();
    s.emitWithAck('booking:join', {'bookingId': bookingId}, ack: (dynamic res) {
      final ok = res is Map && res['ok'] == true;
      if (!completer.isCompleted) completer.complete(ok);
    });
    return completer.future.timeout(
      const Duration(seconds: 5),
      onTimeout: () => false,
    );
  }

  void leaveBookingRoom(String bookingId) {
    _joinedBookingRooms.remove(bookingId);
  }

  void emitLocationUpdate({
    required double latitude,
    required double longitude,
    double? heading,
    double? speedKph,
    int? batteryPercentage,
    String? bookingId,
  }) {
    final payload = <String, dynamic>{
      'latitude': latitude,
      'longitude': longitude,
      'heading': ?heading,
      'speedKph': ?speedKph,
      'batteryPercentage': ?batteryPercentage,
      'bookingId': ?bookingId,
    };

    final s = _socket;
    if (s != null && s.connected) {
      s.emit('location:update', payload);
    } else {
      if (_pendingQueue.length >= 20) _pendingQueue.removeAt(0);
      _pendingQueue.add((event: 'location:update', payload: payload));
    }
  }

  void _rejoinRoomsAndFlushQueue() {
    final s = _socket;
    if (s == null || !s.connected) return;

    for (final roomBookingId in _joinedBookingRooms) {
      s.emit('booking:join', {'bookingId': roomBookingId});
    }

    while (_pendingQueue.isNotEmpty) {
      final item = _pendingQueue.removeAt(0);
      s.emit(item.event, item.payload);
    }
  }

  void disconnect() {
    _socket?.dispose();
    _socket = null;
    _activeSocketUrl = null;
    _setState(RealtimeConnectionState.disconnected);
  }

  void dispose() {
    disconnect();
    _connectionCtrl.close();
    _bookingStatusCtrl.close();
    _bookingLocationCtrl.close();
    _dispatchOfferCtrl.close();
  }
}
