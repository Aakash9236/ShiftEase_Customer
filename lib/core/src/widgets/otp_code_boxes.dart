import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Production 6-box OTP input backed by a single unified numeric [TextField]
/// so Android soft-keyboard backspace, clipboard paste, and SMS autofill work seamlessly.
class OtpCodeBoxes extends StatefulWidget {
  const OtpCodeBoxes({
    super.key,
    required this.controller,
    this.length = 6,
    this.validator,
    this.onCompleted,
    this.onChanged,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final int length;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onChanged;
  final bool autofocus;

  @override
  State<OtpCodeBoxes> createState() => _OtpCodeBoxesState();
}

class _OtpCodeBoxesState extends State<OtpCodeBoxes> {
  final FocusNode _focusNode = FocusNode();
  String _lastCode = '';

  @override
  void initState() {
    super.initState();
    _lastCode = widget.controller.text;
    widget.controller.addListener(_handleControllerChanged);
    _focusNode.addListener(_handleFocusChanged);
  }

  @override
  void didUpdateWidget(covariant OtpCodeBoxes oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleControllerChanged);
      _lastCode = widget.controller.text;
      widget.controller.addListener(_handleControllerChanged);
    }
  }

  void _handleFocusChanged() {
    if (mounted) setState(() {});
  }

  void _handleControllerChanged() {
    final text = widget.controller.text;
    if (text != _lastCode) {
      _lastCode = text;
      widget.onChanged?.call(text);
      if (text.length == widget.length) {
        widget.onCompleted?.call(text);
      }
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleControllerChanged);
    _focusNode.removeListener(_handleFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return FormField<String>(
      initialValue: widget.controller.text,
      validator: (_) => widget.validator?.call(widget.controller.text),
      builder: (field) {
        final code = widget.controller.text;
        final hasError = field.hasError;
        final hasFocus = _focusNode.hasFocus;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _focusNode.requestFocus(),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final totalGap = (widget.length - 1) * 8.0;
                      final rawWidth = (constraints.maxWidth - totalGap) / widget.length;
                      final boxWidth = rawWidth.clamp(38.0, 54.0);
                      final boxHeight = (boxWidth * 1.18).clamp(48.0, 60.0);

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(widget.length, (i) {
                          final isFilled = i < code.length;
                          final isActive = hasFocus &&
                              ((i == code.length) ||
                                  (code.length == widget.length && i == widget.length - 1));
                          final digit = isFilled ? code[i] : '';

                          final Color borderColor;
                          final Color fillColor;
                          final double borderWidth;

                          if (hasError) {
                            borderColor = c.danger;
                            fillColor = c.danger.withValues(alpha: 0.05);
                            borderWidth = isActive ? 2.0 : 1.4;
                          } else if (isActive) {
                            borderColor = c.primary;
                            fillColor = c.primary.withValues(alpha: 0.06);
                            borderWidth = 2.0;
                          } else if (isFilled) {
                            borderColor = c.primary.withValues(alpha: 0.65);
                            fillColor = c.surface;
                            borderWidth = 1.5;
                          } else {
                            borderColor = c.border;
                            fillColor = c.background;
                            borderWidth = 1.2;
                          }

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            curve: Curves.easeOutCubic,
                            width: boxWidth,
                            height: boxHeight,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: fillColor,
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                              border: Border.all(color: borderColor, width: borderWidth),
                              boxShadow: isActive && !hasError
                                  ? [
                                      BoxShadow(
                                        color: c.primary.withValues(alpha: 0.14),
                                        blurRadius: 10,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: isFilled
                                ? Text(
                                    digit,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: c.textPrimary,
                                    ),
                                  )
                                : isActive
                                    ? Container(
                                        width: 2,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          color: c.primary,
                                          borderRadius: BorderRadius.circular(2),
                                        ),
                                      )
                                    : Container(
                                        width: 6,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: c.disabled.withValues(alpha: 0.55),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                          );
                        }),
                      );
                    },
                  ),
                  // Transparent interactive TextField overlay capturing keyboard, paste, SMS autofill, and tests
                  Positioned.fill(
                    child: Opacity(
                      opacity: 0.0,
                      child: TextField(
                        controller: widget.controller,
                        focusNode: _focusNode,
                        autofocus: widget.autofocus,
                        enableInteractiveSelection: false,
                        showCursor: false,
                        maxLength: widget.length,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(widget.length),
                        ],
                        onChanged: (v) {
                          field.didChange(v);
                        },
                        decoration: const InputDecoration(
                          counterText: '',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          fillColor: Colors.transparent,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (hasError && field.errorText != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 15, color: c.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      field.errorText!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: c.danger,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
