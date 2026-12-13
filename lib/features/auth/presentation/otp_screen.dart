import 'dart:async';

import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.mobileNumber,
    this.devMockOtp,
  });

  final String mobileNumber;
  final String? devMockOtp;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _otpController;
  bool _verifying = false;
  bool _resending = false;
  int _cooldown = 60;
  Timer? _timer;
  String? _latestDevOtp;

  @override
  void initState() {
    super.initState();
    _latestDevOtp = widget.devMockOtp;
    _otpController = TextEditingController();
    _startCooldown();
  }

  void _startCooldown() {
    _timer?.cancel();
    _cooldown = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_cooldown <= 0) {
        t.cancel();
      } else {
        setState(() => _cooldown--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (!(_formKey.currentState?.validate() ?? false) || _verifying) return;
    setState(() => _verifying = true);
    try {
      await context.read<AuthBloc>().verifyOtp(
            mobileNumber: widget.mobileNumber,
            otp: _otpController.text,
            preferredRole: 'CUSTOMER',
          );
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  Future<void> _resend() async {
    if (_cooldown > 0 || _resending) return;
    setState(() => _resending = true);
    try {
      final res =
          await context.read<CoreServices>().authRepository.requestOtp(widget.mobileNumber);
      if (!mounted) return;
      setState(() => _latestDevOtp = res.devMockOtp);
      _startCooldown();
      AppFeedback.showSuccess(context, res.message);
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _resending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          fallbackRouteCallback: () => context.go('/login'),
        ),
        title: const Text('Verify OTP'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StaggeredEntrance(
                      index: 0,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: AppGradients.primary,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                          boxShadow: AppSpacing.softShadow(context),
                        ),
                        child: const Icon(
                          Icons.mark_email_read_outlined,
                          size: 28,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Verification Code',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Enter the 6-digit code sent to ${widget.mobileNumber}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        TextButton(
                          onPressed: _verifying ? null : () => context.pop(),
                          child: const Text('Change'),
                        ),
                      ],
                    ),
                    if (_latestDevOtp != null && _latestDevOtp!.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppCard(
                        backgroundColor: c.primary.withValues(alpha: 0.08),
                        borderColor: c.primary.withValues(alpha: 0.28),
                        onTap: () => _otpController.text = _latestDevOtp!,
                        child: Row(
                          children: [
                            Icon(Icons.developer_mode, size: 18, color: c.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'Dev OTP: $_latestDevOtp (Tap to autofill)',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: c.primary,
                                ),
                              ),
                            ),
                            Icon(Icons.touch_app_rounded, size: 16, color: c.primary),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    StaggeredEntrance(
                      index: 1,
                      child: AppCard(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '6-Digit Security Code',
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    color: c.textSecondary,
                                  ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            OtpCodeBoxes(
                              controller: _otpController,
                              validator: AppValidators.otp,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppButton(
                              label: 'Verify & Continue',
                              icon: Icons.verified_rounded,
                              isLoading: _verifying,
                              onPressed: _verify,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Center(
                      child: TextButton.icon(
                        onPressed: (_cooldown > 0 || _resending) ? null : _resend,
                        icon: Icon(
                          Icons.refresh_rounded,
                          size: 16,
                          color: (_cooldown > 0 || _resending) ? c.disabled : c.primary,
                        ),
                        label: Text(
                          _cooldown > 0 ? 'Resend code in ${_cooldown}s' : 'Resend OTP',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
