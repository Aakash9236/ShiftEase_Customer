import 'package:flutter/material.dart';

import '../errors/app_exception.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/validators.dart';
import 'app_button.dart';
import 'app_text_field.dart';

/// Semantic floating snackbar helpers.
class AppFeedback {
  AppFeedback._();

  /// Attach to MaterialApp / MaterialApp.router [scaffoldMessengerKey] so snackbars
  /// never fail during route teardown or async callback transitions.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static void showSuccess(BuildContext context, String message) {
    _show(context, message, context.colors.success, Icons.check_circle_outline);
  }

  static void showInfo(BuildContext context, String message) {
    _show(context, message, context.colors.primary, Icons.info_outline);
  }

  static void showWarning(BuildContext context, String message) {
    _show(
      context,
      message,
      context.colors.warning,
      Icons.warning_amber_rounded,
      foregroundColor: context.colors.onWarning,
    );
  }

  static void showError(BuildContext context, Object error) {
    final msg = error is AppException ? error.message : error.toString();
    _show(context, msg, context.colors.danger, Icons.error_outline);
  }

  static void _show(
    BuildContext context,
    String message,
    Color bg,
    IconData icon, {
    Color foregroundColor = Colors.white,
  }) {
    final messenger = messengerKey.currentState ??
        (context.mounted ? ScaffoldMessenger.maybeOf(context) : null);
    if (messenger == null || !messenger.mounted) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: bg,
        content: Row(
          children: [
            Icon(icon, color: foregroundColor, size: 18),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: foregroundColor, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Confirmation dialog for destructive or sensitive mutations.
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    bool isDanger = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          AppButton(
            label: confirmLabel,
            variant: isDanger ? AppButtonVariant.danger : AppButtonVariant.primary,
            expand: false,
            height: 40,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Modern bottom sheet prompting for a validated reason string.
  static Future<String?> showReasonBottomSheet(
    BuildContext context, {
    required String title,
    required String subtitle,
    String label = 'Reason',
    String hint = 'Enter clear details...',
    String submitLabel = 'Submit',
    int minLength = 3,
    int maxLength = 500,
    bool required = true,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ReasonSheetContent(
        title: title,
        subtitle: subtitle,
        label: label,
        hint: hint,
        submitLabel: submitLabel,
        minLength: minLength,
        maxLength: maxLength,
        required: required,
      ),
    );
  }
}

class _ReasonSheetContent extends StatefulWidget {
  const _ReasonSheetContent({
    required this.title,
    required this.subtitle,
    required this.label,
    required this.hint,
    required this.submitLabel,
    required this.minLength,
    required this.maxLength,
    required this.required,
  });

  final String title;
  final String subtitle;
  final String label;
  final String hint;
  final String submitLabel;
  final int minLength;
  final int maxLength;
  final bool required;

  @override
  State<_ReasonSheetContent> createState() => _ReasonSheetContentState();
}

class _ReasonSheetContentState extends State<_ReasonSheetContent> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xxs),
            Text(widget.subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _controller,
              label: widget.label,
              hint: widget.hint,
              maxLines: 3,
              maxLength: widget.maxLength,
              validator: widget.required
                  ? (v) => AppValidators.requiredText(
                        v,
                        label: widget.label,
                        minLength: widget.minLength,
                        maxLength: widget.maxLength,
                      )
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Cancel',
                    variant: AppButtonVariant.outline,
                    onPressed: () => Navigator.of(context).pop(null),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AppButton(
                    label: widget.submitLabel,
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        Navigator.of(context).pop(_controller.text.trim());
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
