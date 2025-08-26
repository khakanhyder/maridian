import 'package:local_auth/local_auth.dart';
import 'package:meridian/utils/imports.dart';

class SecuritySettingViewModel extends BaseViewModel {
  bool isBiometricEnabled = false;

  SecuritySettingViewModel() {
    checkBiometricStatus();
  }

  onCheckBiometric(BuildContext context) async {}

  void toggleBiometric(BuildContext context, bool value) async {
    if (value) {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext ctx) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'You need to login again to enable biometric authentication.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlineButton(
                        onTap: () {
                          isBiometricEnabled = false;
                          AppPreferences().saveKey(
                            'biometric-enabled',
                            isBiometricEnabled.toString(),
                          );
                          notifyListeners();
                          ctx.pop();
                        },
                        label: 'Cancel',
                      ),
                    ),
                    20.spaceX,
                    Expanded(
                      child: AppLoadingButton(
                        onTap: () {
                          isBiometricEnabled = true;
                          AppPreferences().saveKey(
                            'biometric-enabled',
                            isBiometricEnabled.toString(),
                          );
                          SessionManager.logout();
                        },
                        btnLabel: 'Logout',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    } else {
      isBiometricEnabled = false;
      AppPreferences().saveKey(
        'biometric-enabled',
        isBiometricEnabled.toString(),
      );
      AppPreferences().deleteKey('username');
      AppPreferences().deleteKey('password');
      notifyListeners();
      LocalAuthentication().stopAuthentication();
    }
  }

  Future<void> checkBiometricStatus() async {
    String? status =
        await AppPreferences().getKey('biometric-enabled') ?? 'false';
    isBiometricEnabled = status.toLowerCase() == 'true';
    notifyListeners();
  }
}
