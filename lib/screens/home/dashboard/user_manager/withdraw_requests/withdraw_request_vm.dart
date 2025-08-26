import 'package:meridian/models/withdraw_requests.dart';
import 'package:meridian/utils/imports.dart';

class WithdrawRequestViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  List<WithdrawRequest> withdrawRequests = [];
  String? subManagerId;
  BuildContext context;
  bool isSubManager;

  WithdrawRequestViewModel(this.context, this.isSubManager, this.subManagerId) {
    fetchWithdrawRequests();
  }

  Future<void> fetchWithdrawRequests({String search = ''}) async {
    setBusy(true);
    Map<String, dynamic> req = {'per_page': 1000, 'search': search};

    if (subManagerId != null) {
      req.addAll({'sub_manager_id': subManagerId});
    }

    final resp = await apiClient.get<WithdrawRequestList>(
      endPoint: subManagerId != null || isSubManager
          ? 'closing/my-sub-user-withdraw-requests'
          : 'closing/my-user-withdraw-requests',
      request: req,
      fromJson: WithdrawRequestList.fromJson,
    );
    if (resp.status == 'Ok') {
      withdrawRequests = resp.data?.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? 'Unknown Error');
    }
    setBusy(false);
  }
}
