import '../constants/app_constants.dart';
import '../constants/strings.dart';

/// Form field validators shared across auth screens.
///
/// Each function returns `null` when the input is valid, or an error string
/// suitable for a `TextFormField.validator` callback otherwise.
class Validators {
  Validators._();

  static final RegExp _emailPattern = RegExp(
    r'^[\w\.\-\+]+@[\w\-]+\.[\w\-\.]+$',
  );

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return AppStrings.errorEmailRequired;
    if (!_emailPattern.hasMatch(trimmed)) return AppStrings.errorEmailInvalid;
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.errorPasswordRequired;
    if (v.length < AppConstants.minPasswordLength) {
      return AppStrings.errorPasswordTooShort;
    }
    return null;
  }

  static String? Function(String?) confirmPassword(
    String? Function() password,
  ) {
    return (String? value) {
      if (value != password()) return AppStrings.errorPasswordMismatch;
      return null;
    };
  }

  static String? name(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return AppStrings.errorNameRequired;
    return null;
  }
}
