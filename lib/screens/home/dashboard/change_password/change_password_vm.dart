import 'package:meridian/utils/imports.dart';

class ChangePasswordViewModel extends BaseViewModel {
  AppPreferences preferences = AppPreferences();
  final APIClient _apiClient = APIClient();
  final formKey = GlobalKey<FormState>();
  bool isCurrentPasswordObs = true;
  bool isNewPasswordObs = true;
  bool isPasswordObs = true;
  String? currentPassword;
  String? newPassword;
  String? password;

  onSavePassword(String? v) => password = v?.trim();
  onSaveNewPassword(String? v) => newPassword = v?.trim();
  onSaveCurrentPassword(String? v) => currentPassword = v?.trim();

  String? validatePassword(String? value) {
    final password = value?.trim() ?? '';

    if (password.isEmpty) return 'Password is required';
    if (password.contains(' ') || password.contains('|')) {
      return 'Password must not contain spaces or "|"';
    }
    if (password.length < 8) return 'Must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Must contain an uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Must contain a lowercase letter';
    }
    if (!RegExp(r'[0-9!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return 'Must contain a number or symbol';
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    final confirm = value?.trim() ?? '';
    if (confirm != password?.trim()) {
      return 'Passwords do not match';
    }
    return null;
  }

  void togglePasswordVisibility() {
    isPasswordObs = !isPasswordObs;
    notifyListeners();
  }

  void toggleNewPasswordVisibility() {
    isNewPasswordObs = !isNewPasswordObs;
    notifyListeners();
  }

  void toggleCurrentPasswordVisibility() {
    isCurrentPasswordObs = !isCurrentPasswordObs;
    notifyListeners();
  }

  Future<void> updatePassword(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    setBusy(true);
    final resp = await _apiClient.patch(
      isLogin: true,
      endPoint: 'user/update-my-password',
      request: {"current_password": currentPassword, "new_password": password},
    );

    if (resp.status == 'Ok') {
      context.showSuccessSnack('Password Updated');
      String? status = await preferences.getKey('biometric-enabled');
      if (status?.toLowerCase() == 'true') {
        preferences.saveKey('password', password!);
      }
      SessionManager.logout();
    } else {
      context.showErrorSnack('Error: ${resp.message}');
    }

    setBusy(false);
  }
}
