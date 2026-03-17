class AppValidation {
  static String? validateText(final String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    } else if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  static String? validateEmail(final String ?value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    } else if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w]{2,4}$').hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(final String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'this field is required ';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateConiformPassword(
    final String? value,
    final String? password,
  ) {
    if (value == null || value.trim().isEmpty) {
      return 'this field is required ';
    } else if (value != password) {
      return "Password don't match";
    }
    return null;
  }
}
