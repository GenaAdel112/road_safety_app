class AppValidators {
  const AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final RegExp _dobRegex = RegExp(
    r'^(0?[1-9]|[12][0-9]|3[01])\s*/\s*(0?[1-9]|1[0-2])\s*/\s*(19\d\d|20\d\d)$',
  );

  static String? validateRequired(
    String? value, {
    required String emptyMessage,
  }) {
    if (value == null || value.trim().isEmpty) return emptyMessage;
    return null;
  }

  /// Validates standard email / Gmail format (e.g. name@gmail.com).
  static String? validateEmail(
    String? value, {
    bool isArabic = false,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return isArabic
          ? 'يرجى إدخال البريد الإلكتروني'
          : 'Please enter your email address';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return isArabic
          ? 'أدخل بريدًا إلكترونيًا صحيحًا مثل name@gmail.com'
          : 'Enter a valid email address (e.g. name@gmail.com)';
    }
    final domain = trimmed.split('@').last.toLowerCase();
    if (domain.startsWith('.') || domain.endsWith('.') || !domain.contains('.')) {
      return isArabic
          ? 'صيغة البريد الإلكتروني غير صحيحة'
          : 'Invalid email domain format';
    }
    return null;
  }

  /// Converts Arabic-Indic digits (`٠-٩`) to Western digits (`0-9`).
  static String normalizeDigits(String input) {
    const eastern = '٠١٢٣٤٥٦٧٨٩';
    const persian = '۰۱۲۳۴۵۶۷۸۹';
    final buf = StringBuffer();
    for (final rune in input.runes) {
      final ch = String.fromCharCode(rune);
      final idxEastern = eastern.indexOf(ch);
      if (idxEastern != -1) {
        buf.write(idxEastern);
        continue;
      }
      final idxPersian = persian.indexOf(ch);
      if (idxPersian != -1) {
        buf.write(idxPersian);
        continue;
      }
      buf.write(ch);
    }
    return buf.toString();
  }

  /// Validates either a properly formatted email or a phone number (8+ digits).
  static String? validateEmailOrPhone(
    String? value, {
    bool isArabic = false,
  }) {
    final trimmed = normalizeDigits(value?.trim() ?? '');
    if (trimmed.isEmpty) {
      return isArabic
          ? 'أدخل البريد الإلكتروني أو رقم الهاتف'
          : 'Enter your email or phone number';
    }
    if (trimmed.contains('@') || RegExp(r'[a-zA-Z]').hasMatch(trimmed)) {
      return validateEmail(trimmed, isArabic: isArabic);
    }
    final digitsOnly = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 8) {
      return isArabic
          ? 'أدخل رقم هاتف صحيحًا أو بريدًا إلكترونيًا'
          : 'Enter a valid phone number or email address';
    }
    return null;
  }

  static String? validatePassword(
    String? value, {
    bool isArabic = false,
    int minLength = 6,
  }) {
    if (value == null || value.length < minLength) {
      return isArabic
          ? 'كلمة المرور يجب أن تكون $minLength أحرف على الأقل'
          : 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? validateDateOfBirth(
    String? value, {
    bool isArabic = false,
  }) {
    final trimmed = normalizeDigits(value?.trim() ?? '');
    if (trimmed.isEmpty) {
      return isArabic
          ? 'أدخل تاريخ الميلاد بصيغة DD / MM / YYYY'
          : 'Enter date of birth (DD / MM / YYYY)';
    }
    if (!_dobRegex.hasMatch(trimmed)) {
      return isArabic
          ? 'الصيغة الصحيحة: يوم / شهر / سنة (مثال 15/08/2002)'
          : 'Use format DD / MM / YYYY (e.g. 15/08/2002)';
    }
    return null;
  }
}
