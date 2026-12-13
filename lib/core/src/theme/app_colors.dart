import 'package:flutter/material.dart';

/// Signature brand gradients.
/// Reserve [primary] strictly for Splash Screen, Login Header, CTA Banners,
/// Premium Cards, and Important Highlights.
class AppGradients {
  AppGradients._();

  static const LinearGradient primary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2563EB),
      Color(0xFF14B8A6),
    ],
  );
}

/// Semantic color tokens exposed via [ThemeExtension] for consistent Light and Dark UI.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.primary,
    required this.primaryHover,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.danger,
    required this.onDanger,
    required this.info,
    required this.onInfo,
    required this.background,
    required this.surface,
    required this.card,
    required this.border,
    required this.divider,
    required this.textPrimary,
    required this.textSecondary,
    required this.disabled,
    required this.icon,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.statusPending,
    required this.statusAccepted,
    required this.statusAssigned,
    required this.statusOnTheWay,
    required this.statusArrived,
    required this.statusInProgress,
    required this.statusCompleted,
    required this.statusCancelled,
    required this.statusRefunded,
  });

  final Color primary;
  final Color primaryHover;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color accent;
  final Color onAccent;
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color danger;
  final Color onDanger;
  final Color info;
  final Color onInfo;
  final Color background;
  final Color surface;
  final Color card;
  final Color border;
  final Color divider;
  final Color textPrimary;
  final Color textSecondary;
  final Color disabled;
  final Color icon;
  final Color shimmerBase;
  final Color shimmerHighlight;

  // Granular lifecycle status tokens
  final Color statusPending;
  final Color statusAccepted;
  final Color statusAssigned;
  final Color statusOnTheWay;
  final Color statusArrived;
  final Color statusInProgress;
  final Color statusCompleted;
  final Color statusCancelled;
  final Color statusRefunded;

  /// Alias matching standard error terminology.
  Color get error => danger;
  Color get onError => onDanger;

  static const AppSemanticColors light = AppSemanticColors(
    primary: Color(0xFF2563EB),
    primaryHover: Color(0xFF1D4ED8),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF14B8A6),
    onSecondary: Color(0xFFFFFFFF),
    accent: Color(0xFFF59E0B),
    onAccent: Color(0xFF0F172A),
    success: Color(0xFF22C55E),
    onSuccess: Color(0xFFFFFFFF),
    warning: Color(0xFFF59E0B),
    onWarning: Color(0xFF0F172A),
    danger: Color(0xFFEF4444),
    onDanger: Color(0xFFFFFFFF),
    info: Color(0xFF0EA5E9),
    onInfo: Color(0xFFFFFFFF),
    background: Color(0xFFF8FAFC),
    surface: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    border: Color(0xFFE2E8F0),
    divider: Color(0xFFCBD5E1),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    disabled: Color(0xFF94A3B8),
    icon: Color(0xFF334155),
    shimmerBase: Color(0xFFE2E8F0),
    shimmerHighlight: Color(0xFFF8FAFC),
    statusPending: Color(0xFFF59E0B),
    statusAccepted: Color(0xFF2563EB),
    statusAssigned: Color(0xFF06B6D4),
    statusOnTheWay: Color(0xFF8B5CF6),
    statusArrived: Color(0xFF0EA5E9),
    statusInProgress: Color(0xFFF97316),
    statusCompleted: Color(0xFF22C55E),
    statusCancelled: Color(0xFFEF4444),
    statusRefunded: Color(0xFF64748B),
  );

  static const AppSemanticColors dark = AppSemanticColors(
    primary: Color(0xFF3B82F6),
    primaryHover: Color(0xFF2563EB),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF2DD4BF),
    onSecondary: Color(0xFF042F2E),
    accent: Color(0xFFFBBF24),
    onAccent: Color(0xFF0F172A),
    success: Color(0xFF4ADE80),
    onSuccess: Color(0xFF052E16),
    warning: Color(0xFFFBBF24),
    onWarning: Color(0xFF451A03),
    danger: Color(0xFFF87171),
    onDanger: Color(0xFF450A0A),
    info: Color(0xFF38BDF8),
    onInfo: Color(0xFF082F49),
    background: Color(0xFF0B1120),
    surface: Color(0xFF111827),
    card: Color(0xFF1E293B),
    border: Color(0xFF334155),
    divider: Color(0xFF334155),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    disabled: Color(0xFF64748B),
    icon: Color(0xFFCBD5E1),
    shimmerBase: Color(0xFF1E293B),
    shimmerHighlight: Color(0xFF334155),
    statusPending: Color(0xFFFBBF24),
    statusAccepted: Color(0xFF60A5FA),
    statusAssigned: Color(0xFF22D3EE),
    statusOnTheWay: Color(0xFFA78BFA),
    statusArrived: Color(0xFF38BDF8),
    statusInProgress: Color(0xFFFB923C),
    statusCompleted: Color(0xFF4ADE80),
    statusCancelled: Color(0xFFF87171),
    statusRefunded: Color(0xFF94A3B8),
  );

  @override
  AppSemanticColors copyWith({
    Color? primary,
    Color? primaryHover,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? onAccent,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? danger,
    Color? onDanger,
    Color? info,
    Color? onInfo,
    Color? background,
    Color? surface,
    Color? card,
    Color? border,
    Color? divider,
    Color? textPrimary,
    Color? textSecondary,
    Color? disabled,
    Color? icon,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? statusPending,
    Color? statusAccepted,
    Color? statusAssigned,
    Color? statusOnTheWay,
    Color? statusArrived,
    Color? statusInProgress,
    Color? statusCompleted,
    Color? statusCancelled,
    Color? statusRefunded,
  }) {
    return AppSemanticColors(
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      disabled: disabled ?? this.disabled,
      icon: icon ?? this.icon,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      statusPending: statusPending ?? this.statusPending,
      statusAccepted: statusAccepted ?? this.statusAccepted,
      statusAssigned: statusAssigned ?? this.statusAssigned,
      statusOnTheWay: statusOnTheWay ?? this.statusOnTheWay,
      statusArrived: statusArrived ?? this.statusArrived,
      statusInProgress: statusInProgress ?? this.statusInProgress,
      statusCompleted: statusCompleted ?? this.statusCompleted,
      statusCancelled: statusCancelled ?? this.statusCancelled,
      statusRefunded: statusRefunded ?? this.statusRefunded,
    );
  }

  @override
  AppSemanticColors lerp(covariant ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t) ?? primaryHover,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t) ?? onSecondary,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      success: Color.lerp(success, other.success, t) ?? success,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t) ?? onSuccess,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      onWarning: Color.lerp(onWarning, other.onWarning, t) ?? onWarning,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
      onDanger: Color.lerp(onDanger, other.onDanger, t) ?? onDanger,
      info: Color.lerp(info, other.info, t) ?? info,
      onInfo: Color.lerp(onInfo, other.onInfo, t) ?? onInfo,
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      card: Color.lerp(card, other.card, t) ?? card,
      border: Color.lerp(border, other.border, t) ?? border,
      divider: Color.lerp(divider, other.divider, t) ?? divider,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      disabled: Color.lerp(disabled, other.disabled, t) ?? disabled,
      icon: Color.lerp(icon, other.icon, t) ?? icon,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t) ?? shimmerBase,
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t) ?? shimmerHighlight,
      statusPending: Color.lerp(statusPending, other.statusPending, t) ?? statusPending,
      statusAccepted: Color.lerp(statusAccepted, other.statusAccepted, t) ?? statusAccepted,
      statusAssigned: Color.lerp(statusAssigned, other.statusAssigned, t) ?? statusAssigned,
      statusOnTheWay: Color.lerp(statusOnTheWay, other.statusOnTheWay, t) ?? statusOnTheWay,
      statusArrived: Color.lerp(statusArrived, other.statusArrived, t) ?? statusArrived,
      statusInProgress: Color.lerp(statusInProgress, other.statusInProgress, t) ?? statusInProgress,
      statusCompleted: Color.lerp(statusCompleted, other.statusCompleted, t) ?? statusCompleted,
      statusCancelled: Color.lerp(statusCancelled, other.statusCancelled, t) ?? statusCancelled,
      statusRefunded: Color.lerp(statusRefunded, other.statusRefunded, t) ?? statusRefunded,
    );
  }
}

extension SemanticColorsContext on BuildContext {
  AppSemanticColors get colors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;
}
