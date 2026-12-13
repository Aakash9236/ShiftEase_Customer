import 'dart:async';

import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../data/customer_bookings_repository.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  LiveTrackingModel? _tracking;
  Object? _error;
  bool _loading = true;
  bool _socketJoined = false;

  StreamSubscription<SocketBookingLocationEvent>? _locSub;
  StreamSubscription<SocketBookingStatusEvent>? _statusSub;

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _bindRealtime();
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await context
          .read<CustomerBookingsRepository>()
          .getLiveTracking(widget.bookingId);
      if (mounted) {
        setState(() {
          _tracking = data;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  Future<void> _bindRealtime() async {
    final socket = context.read<CoreServices>().socketService;
    await socket.connect();
    final joined = await socket.joinBookingRoom(widget.bookingId);
    if (mounted) setState(() => _socketJoined = joined);

    _locSub = socket.bookingLocationStream.listen((evt) {
      if (evt.bookingId != widget.bookingId || !mounted || _tracking == null) return;
      final point = TrackingPoint(
        latitude: evt.latitude,
        longitude: evt.longitude,
        heading: evt.heading,
        speedKph: evt.speedKph,
        recordedAt: evt.recordedAt,
      );
      setState(() {
        _tracking = _tracking!.copyWith(
          liveLocation: point,
          breadcrumbs: [point, ..._tracking!.breadcrumbs].take(30).toList(),
        );
      });
    });

    _statusSub = socket.bookingStatusStream.listen((evt) {
      if (evt.bookingId == widget.bookingId && mounted && _tracking != null) {
        setState(() {
          _tracking = _tracking!.copyWith(bookingStatus: evt.bookingStatus);
        });
      }
    });
  }

  @override
  void dispose() {
    _locSub?.cancel();
    _statusSub?.cancel();
    context.read<CoreServices>().socketService.leaveBookingRoom(widget.bookingId);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Live Tracking'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: _loadInitial),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: _loading
              ? const LoadingShimmerList()
              : _error != null
                  ? ErrorRetryView(error: _error!, onRetry: _loadInitial)
                  : ListView(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      children: [
                        AppCard(
                          gradient: AppGradients.primary,
                          borderColor: Colors.transparent,
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  _socketJoined
                                      ? Icons.sensors_rounded
                                      : Icons.sensors_off_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  _socketJoined
                                      ? 'Live Socket.IO telemetry stream active'
                                      : 'Connected via REST fallback (tap refresh anytime)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: Colors.white),
                                ),
                              ),
                              StatusBadge(
                                status: _tracking!.bookingStatus,
                                compact: true,
                                onGradient: true,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionHeader(
                                title: 'Assigned Provider',
                                icon: Icons.verified_user_outlined,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              if (_tracking!.assignedPartner != null)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    backgroundColor: c.primary.withValues(alpha: 0.12),
                                    child: Icon(Icons.business_rounded, color: c.primary),
                                  ),
                                  title: Text(_tracking!.assignedPartner!.businessName),
                                  subtitle: Text(
                                    'Partner ID #${_tracking!.assignedPartner!.partnerId}',
                                  ),
                                )
                              else if (_tracking!.assignedWorker != null)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    backgroundColor: c.secondary.withValues(alpha: 0.12),
                                    child: Icon(
                                      Icons.engineering_rounded,
                                      color: c.secondary,
                                    ),
                                  ),
                                  title: Text(_tracking!.assignedWorker!.firstName),
                                  subtitle: Text(
                                    'Independent Worker #${_tracking!.assignedWorker!.workerId}',
                                  ),
                                )
                              else
                                const Text('No provider assigned yet.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SectionHeader(
                                title: 'Current GPS Coordinates',
                                icon: Icons.my_location_rounded,
                                iconColor: c.secondary,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              if (_tracking!.liveLocation != null) ...[
                                _coordRow(
                                  'Latitude',
                                  _tracking!.liveLocation!.latitude.toStringAsFixed(6),
                                ),
                                _coordRow(
                                  'Longitude',
                                  _tracking!.liveLocation!.longitude.toStringAsFixed(6),
                                ),
                                if (_tracking!.liveLocation!.speedKph != null)
                                  _coordRow(
                                    'Speed',
                                    '${_tracking!.liveLocation!.speedKph!.toStringAsFixed(1)} km/h',
                                  ),
                                _coordRow(
                                  'Last Update',
                                  AppFormatters.dateTime(
                                      _tracking!.liveLocation!.recordedAt),
                                ),
                              ] else
                                const Text('Waiting for provider GPS signal...'),
                            ],
                          ),
                        ),
                        if (_tracking!.breadcrumbs.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.md),
                          AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SectionHeader(
                                  title: 'Recent GPS Breadcrumbs',
                                  icon: Icons.route_rounded,
                                  count: _tracking!.breadcrumbs.length,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                ..._tracking!.breadcrumbs.take(10).map(
                                      (pt) => ListTile(
                                        dense: true,
                                        contentPadding: EdgeInsets.zero,
                                        leading: Icon(
                                          Icons.place_outlined,
                                          size: 18,
                                          color: c.primary,
                                        ),
                                        title: Text(
                                          '${pt.latitude.toStringAsFixed(5)}, ${pt.longitude.toStringAsFixed(5)}',
                                        ),
                                        trailing: Text(
                                          AppFormatters.dateTime(pt.recordedAt),
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ),
                                    ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
        ),
      ),
    );
  }

  Widget _coordRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(val, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
