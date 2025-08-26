import 'package:meridian/models/profile.dart';
import 'package:meridian/utils/imports.dart';

class HomeVM extends BaseViewModel {
  APIClient apiClient = APIClient();
  AppPreferences preferences = AppPreferences();
  CustomerDashboard customerDashboard = CustomerDashboard();
  Profile profile = Profile();
  UserProfile? userProfile;

  BuildContext context;
  int currentIndex = 0;
  bool showBalance = false;

  HomeVM(this.context) {
    onGetCustomerDashoard();
  }

  onToggleIndex(int index) {
    if (index == 3) {
      showLogoutAlert(context);
    } else {
      currentIndex = index;
    }

    notifyListeners();
  }

  Future<void> onGetCustomerDashoard() async {
    setBusy(true);
    final response = await apiClient.get<CustomerDashboard>(
      endPoint: 'dashboard/customer-dashboard',
      request: {'duration': 'All'},
      fromJson: CustomerDashboard.fromJson,
    );
    if (response.status == 'Ok') {
      if (response.data != null) {
        customerDashboard = response.data!;
      }
    } else {
      context.showErrorSnack('${response.message}');
    }
    onGetProfile();
  }

  onGetProfile() async {
    userProfile = await preferences.getUserProfile();
    final response = await apiClient.get<Profile>(
      endPoint: 'user/view-profile',
      fromJson: Profile.fromJson,
    );
    if (response.status == 'Ok') {
      if (response.data != null) {
        profile = response.data!;
      }
    } else {
      context.showErrorSnack('${response.message}');
    }

    setBusy(false);
  }
}
