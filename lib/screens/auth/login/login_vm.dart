import 'dart:async';

import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:local_auth/local_auth.dart';
import 'package:meridian/models/user_profile.dart';
import 'package:meridian/screens/home/caution/caution_vu.dart';
import 'package:meridian/screens/home/home_vu.dart';
import 'package:meridian/utils/app_preferences.dart';
import 'package:meridian/services/api_client.dart';
import 'package:meridian/utils/app_router.dart';
import '../../../models/login_data.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';

class LoginViewModel extends BaseViewModel {
  BuildContext context;
  bool canCheckBiometrics = false;
  bool isBiometricEnabled = false;
  bool isCheckingUsername = false;
  bool isUsernameValid = false;
  Timer? debounce;

  final LocalAuthentication auth = LocalAuthentication();
  AppPreferences preferences = AppPreferences();
  String authStatus = 'Not Authenticated';
  final formKey = GlobalKey<FormState>();
  APIClient apiClient = APIClient();
  bool isPasswordVisible = true;
  bool isRemeberMe = false;
  String? username;
  String? password;

  LoginViewModel(this.context) {
    onCheckBiometricStatus();
  }

  checkingUserName(bool isChecking) {
    isCheckingUsername = isChecking;
    notifyListeners();
  }

  void onChangeUsername(String? value) {
    username = value?.trim();
    if (debounce?.isActive ?? false) debounce?.cancel();

    debounce = Timer(const Duration(milliseconds: 800), () {
      _validateUsername();
    });
  }

  void onSaveUserName(String? value) {
    username = value?.trim();
  }

  Future<void> _validateUsername() async {
    if (username == null || username!.isEmpty) return;

    checkingUserName(true);
    final resp = await apiClient.post(
      endPoint: 'auth/check-username/$username',
    );

    isUsernameValid = resp.status == 'Ok' && resp.data['is_valid'] == true;
    checkingUserName(false);
  }

  // void onGetUsername(String? value) => username = value ?? '';

  void onGetPassword(String? value) => password = value?.trim();

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleSignedIn() {
    isRemeberMe = !isRemeberMe;
    notifyListeners();
  }

  Future<void> login(
    BuildContext context, {
    bool checkValidation = true,
  }) async {
    if (checkValidation) {
      if (username == null ||
          username!.isEmpty ||
          password == null ||
          password!.isEmpty) {
        context.showErrorSnack('Please enter your Credentials');
        return;
      }
      if (!formKey.currentState!.validate()) {
        return;
      } else {
        formKey.currentState!.save();
      }
    }

    setBusy(true);

    final response = await apiClient.login<LoginData>(
      endPoint: 'auth/customer-login',
      request: {'username': username, 'password': password},
      fromJson: LoginData.fromJson,
    );
    if (response.status == 'Ok') {
      if (response.data != null) {
        apiClient.setAuthToken(response.data?.accessToken);
        if (isRemeberMe) {
          preferences.saveLoginData(response.data!);
        } else {
          // preferences.deleteKey('username');
        }
        String? status = await preferences.getKey('biometric-enabled');
        if (status != null && status.toLowerCase() == 'true') {
          preferences.saveKey('username', username!);
          preferences.saveKey('password', password!);
        }
        await onCheckProfile(context, response.data!);
        context.showSuccessSnack('Login successful');
      }
    } else {
      context.showErrorSnack('Login failed: ${response.message}');
    }
    setBusy(false);
  }

  Future<void> onCheckProfile(BuildContext context, LoginData loginData) async {
    final response = await apiClient.post<UserProfile>(
      endPoint: 'auth/me',
      request: {
        'access_token': loginData.accessToken,
        'token_type': loginData.tokenType,
      },
      fromJson: UserProfile.fromJson,
    );
    if (response.status == 'Ok') {
      if (response.data != null) {
        preferences.saveUserProfile(response.data!);
        preferences.saveKey(
          'mandatory-info',
          '${response.data?.mandatoryInfo ?? false}',
        );
        if (response.data!.mandatoryInfo!) {
          AppRouter.pushReplacement(context, const HomeScreen());
        } else {
          AppRouter.pushReplacement(context, const CautionScreen());
        }
      }
    } else {
      context.showErrorSnack('${response.message}');
    }
  }

  onCheckBiometricStatus() async {
    canCheckBiometrics = await auth.canCheckBiometrics;
    notifyListeners();
  }

  onTapFingerprint() async {
    if (canCheckBiometrics) {
      String? status = await preferences.getKey('biometric-enabled') ?? 'false';
      isBiometricEnabled = status.toLowerCase() == 'true';

      if (isBiometricEnabled) {
        username = await preferences.getKey('username');
        password = await preferences.getKey('password');
        if (username != null && password != null) {
          await authenticate();
        } else {
          context.showErrorSnack(
            'You need to login again to enable biometric authentication.',
          );
        }
      } else {
        context.showErrorSnack(
          'Biometric authentication is not enabled, Please enable it in security settings.',
        );
      }
    }
  }

  Future<void> authenticate() async {
    bool isAuthenticated = false;
    String status;

    try {
      isAuthenticated = await auth.authenticate(
        localizedReason: 'Authenticate to access the app',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
      if (isAuthenticated) {
        await login(context, checkValidation: false);
      }
      status = isAuthenticated
          ? 'Authenticated Successfully'
          : 'Failed to authenticate';
    } catch (e) {
      status = 'Error: $e';
      context.showErrorSnack(status);
    }
  }
}
