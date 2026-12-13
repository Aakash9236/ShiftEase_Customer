/// Input validators matching backend Zod rules verbatim.
class AppValidators {
  AppValidators._();

  static final RegExp _mobileIndiaRegex = RegExp(r'^(?:\+91|91)?[6-9]\d{9}$');
  static final RegExp _strictPlus91Regex = RegExp(r'^\+91[6-9]\d{9}$');
  static final RegExp _otpRegex = RegExp(r'^\d{6}$');
  static final RegExp _pinCodeRegex = RegExp(r'^\d{6}$');
  static final RegExp _isoDateRegex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _codeRegex = RegExp(r'^[A-Z0-9_]+$');

  /// Normalizes a 10-digit or `91...` Indian mobile number to `+91XXXXXXXXXX`.
  static String normalizeIndianMobile(String raw) {
    final trimmed = raw.trim().replaceAll(RegExp(r'\s+'), '');
    if (trimmed.startsWith('+91')) return trimmed;
    if (trimmed.startsWith('91') && trimmed.length == 12) return '+$trimmed';
    if (RegExp(r'^[6-9]\d{9}$').hasMatch(trimmed)) return '+91$trimmed';
    return trimmed;
  }

  static String? mobileNumber(String? value, {bool requirePlus91Prefix = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Enter your mobile number';
    final regex = requirePlus91Prefix ? _strictPlus91Regex : _mobileIndiaRegex;
    if (!regex.hasMatch(text)) {
      return requirePlus91Prefix
          ? 'Use valid format +91 followed by 10 digits'
          : 'Enter a valid 10-digit Indian mobile number';
    }
    return null;
  }

  static String? otp(String? value) {
    final text = value?.trim() ?? '';
    if (!_otpRegex.hasMatch(text)) return 'Enter the 6-digit OTP';
    return null;
  }

  static String? requiredText(String? value, {required String label, int minLength = 1, int maxLength = 500}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return '$label is required';
    if (text.length < minLength) return '$label must be at least $minLength characters';
    if (text.length > maxLength) return '$label must be under $maxLength characters';
    return null;
  }

  static String? emailOptional(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (!_emailRegex.hasMatch(text)) return 'Enter a valid email address';
    return null;
  }

  static String? postalCode(String? value) {
    final text = value?.trim() ?? '';
    if (!_pinCodeRegex.hasMatch(text)) return 'Enter a 6-digit postal PIN code';
    return null;
  }

  static String? isoDate(String? value, {bool required = false, String label = 'Date'}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return required ? '$label is required' : null;
    if (!_isoDateRegex.hasMatch(text) || DateTime.tryParse(text) == null) {
      return 'Use YYYY-MM-DD format';
    }
    return null;
  }

  static String? positiveNumber(String? value, {required String label, double? max}) {
    final num? parsed = num.tryParse(value?.trim() ?? '');
    if (parsed == null || parsed <= 0) return 'Enter a valid $label greater than 0';
    if (max != null && parsed > max) return '$label cannot exceed $max';
    return null;
  }

  static String? nonNegativeInt(String? value, {required String label, int? max}) {
    final int? parsed = int.tryParse(value?.trim() ?? '');
    if (parsed == null || parsed < 0) return 'Enter a valid $label (0 or more)';
    if (max != null && parsed > max) return '$label cannot exceed $max';
    return null;
  }

  static String? coordinate(String? value, {required bool isLatitude}) {
    final num? parsed = num.tryParse(value?.trim() ?? '');
    if (parsed == null) return isLatitude ? 'Latitude is required' : 'Longitude is required';
    if (isLatitude && (parsed < -90 || parsed > 90)) return 'Latitude must be between -90 and 90';
    if (!isLatitude && (parsed < -180 || parsed > 180)) {
      return 'Longitude must be between -180 and 180';
    }
    return null;
  }

  static String? uppercaseCode(String? value, {required String label}) {
    final text = value?.trim() ?? '';
    if (text.length < 2) return '$label must be at least 2 characters';
    if (!_codeRegex.hasMatch(text)) return 'Use uppercase letters, numbers, and underscores only';
    return null;
  }
}
