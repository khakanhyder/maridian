import 'package:meridian/utils/imports.dart';

class ForgotPasswordViewModel extends BaseViewModel {
  final APIClient _apiClient = APIClient();
  String username = '';
  void onSaveUserName(String? v) => username = v ?? '';

  onSave(BuildContext context) async {
    if (username.isNotEmpty) {
      setBusy(true);
      final resp = await _apiClient.post(
        endPoint: 'auth/forgot-password',
        request: {"username": username},
      );
      if (resp.status == 'Ok') {
        String? userId = resp.data['user_id'];
        if (userId != null) {
          AppRouter.push(
            context,
            OTPScreen(userId: userId, userName: username),
          );
          context.showSuccessSnack('OTP sent to your registered email');
        }
      } else {
        context.showErrorSnack('Error: ${resp.message}');
      }
      setBusy(false);
    } else {
      context.showErrorSnack('Please enter a valid User ID');
    }
  }
}
