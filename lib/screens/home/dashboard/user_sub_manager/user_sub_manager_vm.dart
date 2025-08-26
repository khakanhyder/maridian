import 'package:meridian/utils/imports.dart';

class UserSubManagerViewModel extends BaseViewModel {
  BuildContext context;
  APIClient apiClient = APIClient();
  MySubManagerStats myUserStats = MySubManagerStats();

  UserSubManagerViewModel(this.context) {
    onGetMySubManagerStats();
  }

  onGetMySubManagerStats() async {
    setBusy(true);
    final resp = await apiClient.get<MySubManagerStats>(
      endPoint: 'user-manager/my-sub-manager-stats',
      request: {},
      fromJson: MySubManagerStats.fromJson,
    );
    if (resp.status == 'Ok') {
      myUserStats = resp.data ?? MySubManagerStats();
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }
}
