class AppValidators {
  static final RegExp _emailPattern =
      RegExp(r'^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+$');

  static String? requiredText(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }

  static String? email(String? value) {
    final required = requiredText(value, 'Email');
    if (required != null) {
      return required;
    }
    if (!_emailPattern.hasMatch(value!.trim())) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? password(String? value) {
    final required = requiredText(value, 'Password');
    if (required != null) {
      return required;
    }
    if (value!.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? name(String? value) {
    final required = requiredText(value, 'Name');
    if (required != null) {
      return required;
    }
    if (value!.trim().length < 3) {
      return 'Enter a valid name';
    }
    return null;
  }

  static String? nric(String? value) {
    final required = requiredText(value, 'NRIC');
    if (required != null) {
      return required;
    }
    final digitsOnly = RegExp(r'^\d{12}$');
    if (!digitsOnly.hasMatch(value!.trim())) {
      return 'Enter a valid NRIC';
    }
    return null;
  }

  AppValidators._();
}
