import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/core_bloc.dart';
import '../config/app_env.dart';
import '../theme/app_spacing.dart';
import 'app_button.dart';
import 'app_dialogs.dart';
import 'app_text_field.dart';

/// Quick backend connectivity diagnostic & LAN URL switcher sheet for development/testing.
class ServerConfigSheet extends StatefulWidget {
  const ServerConfigSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const ServerConfigSheet(),
    );
  }

  @override
  State<ServerConfigSheet> createState() => _ServerConfigSheetState();
}

class _ServerConfigSheetState extends State<ServerConfigSheet> {
  final _urlCtrl = TextEditingController();
  bool _testing = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _urlCtrl.text = AppEnv.activeHost;
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
  }

  Future<void> _testAndSave([String? overrideUrl]) async {
    if (_testing) return;
    setState(() {
      _testing = true;
      _statusMessage = null;
    });

    final candidate = overrideUrl ?? _urlCtrl.text.trim();
    if (overrideUrl != null) _urlCtrl.text = candidate;

    try {
      final services = context.read<CoreServices>();
      AppEnv.setRuntimeHost(candidate);
      await services.storage.setCustomServerUrl(candidate);
      await services.apiClient.get('/health', parser: (raw) => raw);
      unawaited(services.socketService.reconnectWithLatestToken());
      if (mounted) {
        setState(() => _statusMessage = 'Connected cleanly to ${AppEnv.apiBaseUrl}');
        AppFeedback.showSuccess(context, 'Backend reachable at ${AppEnv.activeHost}');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusMessage = 'Connection failed: $e');
      }
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Backend Server Connection', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Active API: ${AppEnv.apiBaseUrl}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _urlCtrl,
            label: 'Server Base Host',
            hint: 'http://127.0.0.1:5000',
            prefixIcon: Icons.dns_outlined,
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              ActionChip(
                label: const Text('ADB Reverse (127.0.0.1)'),
                onPressed: () => _testAndSave('http://127.0.0.1:5000'),
              ),
              ActionChip(
                label: const Text('Emulator (10.0.2.2)'),
                onPressed: () => _testAndSave('http://10.0.2.2:5000'),
              ),
            ],
          ),
          if (_statusMessage != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(_statusMessage!, style: Theme.of(context).textTheme.bodyMedium),
          ],
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'Test & Save Server URL',
            icon: Icons.network_check_rounded,
            isLoading: _testing,
            onPressed: () => _testAndSave(),
          ),
        ],
      ),
    );
  }
}
