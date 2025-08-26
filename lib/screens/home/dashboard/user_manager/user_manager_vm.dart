import 'package:meridian/utils/imports.dart';
import 'package:meridian/models/my_user_stats.dart';

class UserManagerviewModel extends BaseViewModel {
  TextEditingController transferPointsController = TextEditingController();
  TextEditingController rolloverPointsController = TextEditingController();
  num transferPoints = 0;
  num rolloverPoints = 0;
  BuildContext context;
  String? subManagerId;
  bool isSubManager;
  APIClient apiClient = APIClient();
  MyUserStats myUserStats = MyUserStats();

  UserManagerviewModel(this.context, this.subManagerId, this.isSubManager) {
    onGetMyUserStats();
  }

  // user-manager/my-sub-user-stats?sub_manager_id=1bafd6c8-43b7-4502-a1c5-429bb00c798e
  onGetMyUserStats() async {
    setBusy(true);
    final resp = await apiClient.get<MyUserStats>(
      endPoint: subManagerId != null || isSubManager
          ? 'user-manager/my-sub-user-stats'
          : 'user-manager/my-user-stats',
      request: subManagerId != null ? {'sub_manager_id': subManagerId} : {},
      fromJson: MyUserStats.fromJson,
    );
    if (resp.status == 'Ok') {
      myUserStats = resp.data ?? MyUserStats();
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }

  onManagerChargesRequest(
    BuildContext context,
    VoidCallback stopLoading, {
    required num closingPoint,
  }) async {
    if (transferPoints + rolloverPoints != closingPoint) {
      showGenAlert(
        context,
        'Transfer and Rollover payment should be equal to closing payment',
      );
      stopLoading();
      return;
    }
    Map<String, dynamic> req = {
      "is_charges": true,
      "request_type": subManagerId != null || isSubManager
          ? "SUM Request"
          : "UM Request",
      "transfer_amount": transferPoints,
      "rollover_amount": rolloverPoints,
    };
    if (subManagerId != null) {
      req['sub_manager_id'] = subManagerId;
    }
    final resp = await apiClient.post(
      endPoint: subManagerId != null
          ? 'closing/my-sub-manager-closing-request'
          : 'closing/user-closing-request',
      request: req,
    );
    if (resp.status == 'Ok') {
      stopLoading();
      context.showSuccessSnack('Request sent successfully');
      AppRouter.pushAndPopUntilHome(context, HomeScreen());
    } else {
      showGenAlert(context, resp.message ?? '--');
      stopLoading();
    }
  }
}
