import 'package:meridian/utils/imports.dart';
import 'dart:async';

class OTPViewModel extends BaseViewModel {
  String userId;
  String username;
  BuildContext context;
  late Timer timer;
  Duration timeLeft = const Duration(minutes: 2);
  bool isTimerFinished = false;
  bool isResending = false;
  OTPViewModel(this.context, this.userId, this.username) {
    _startTimer();
  }

  final APIClient _apiClient = APIClient();
  String otp = '';
  void onSaveEmail(String? v) => otp = v?.trim() ?? '';
  void _startTimer() {
    isTimerFinished = false;
    timeLeft = const Duration(minutes: 2);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (timeLeft.inSeconds > 0) {
        timeLeft -= const Duration(seconds: 1);
        notifyListeners();
      } else {
        timer.cancel();
        isTimerFinished = true;
        notifyListeners();
      }
    });
  }

  resedBusy(bool loading) {
    isResending = loading;
    notifyListeners();
  }

  void onResendPressed() async {
    timer.cancel();
    resedBusy(true);
    final resp = await _apiClient.post(
      endPoint: 'auth/forgot-password',
      request: {"username": username},
    );
    if (resp.status == 'Ok') {
      userId = resp.data['user_id'];
      context.showSuccessSnack('OTP sent to your registered email');
    } else {
      context.showErrorSnack('Error: ${resp.message}');
    }
    resedBusy(false);
    _startTimer();
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  onSave(BuildContext context) async {
    if (otp.length == 6) {
      setBusy(true);
      final resp = await _apiClient.post(
        endPoint: 'auth/verify-otp',
        request: {"user_id": userId, "otp_code": otp},
      );
      if (resp.status == 'Ok') {
        String? token = resp.data['token'];
        if (token != null) {
          AppRouter.push(context, UpdatePasswordScreen(token: token));
        }
      } else {
        context.showErrorSnack('Error: ${resp.message}');
      }
      setBusy(false);
    } else {
      context.showErrorSnack('Please enter 6-digit OTP');
    }
  }
}
