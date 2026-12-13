import 'package:intl/intl.dart';

/// Shared human-readable currency, date, and label formatters.
class AppFormatters {
  AppFormatters._();

  static final NumberFormat _inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final NumberFormat _inrCompactFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static String currency(num? amount, {bool showDecimals = true}) {
    final val = amount ?? 0;
    if (!showDecimals || val == val.roundToDouble()) {
      return _inrCompactFormat.format(val);
    }
    return _inrFormat.format(val);
  }

  static String dateTime(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return iso;
    return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
  }

  static String dateOnly(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return iso;
    return DateFormat('dd MMM yyyy').format(dt);
  }

  static String humanStatus(String raw) {
    if (raw.isEmpty) return 'Unknown';
    return raw
        .toLowerCase()
        .split('_')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  static String roleLabel(String role) {
    switch (role) {
      case 'CUSTOMER':
        return 'Customer';
      case 'PARTNER':
        return 'Service Partner';
      case 'DRIVER':
        return 'Fleet Driver';
      case 'WORKER':
        return 'Field Worker';
      case 'ADMIN':
        return 'Administrator';
      case 'SUPER_ADMIN':
        return 'Super Admin';
      default:
        return humanStatus(role);
    }
  }
}
