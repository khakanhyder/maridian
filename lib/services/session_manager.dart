import 'package:meridian/utils/imports.dart';

class SessionManager {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static void logout() {
    APIClient().setAuthToken(null);
    AppPreferences().deleteKey('login-data');
    AppRouter.pushAndPopUntilHome(navigatorKey.currentContext!, LoginScreen());
  }
}
