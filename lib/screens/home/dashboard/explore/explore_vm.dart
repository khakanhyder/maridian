import 'package:meridian/screens/home/dashboard/receipt.vu.dart';
import 'package:meridian/utils/imports.dart';

class ExploreViewModel extends BaseViewModel {
  CustomerDashboard customerDashboard = CustomerDashboard();

  UserProfile? userProfile;
  APIClient apiClient = APIClient();
  TextEditingController transferPointsController = TextEditingController();
  TextEditingController rolloverPointsController = TextEditingController();
  TextEditingController outputPointsController = TextEditingController();
  bool showBalance = false;

  num closingPoints = 0;
  num transferPoints = 0;
  num rolloverPoints = 0;
  num outputPoints = 0;
  List<Color> dtColors = [Color(0xffA069FF), Color(0xff1177A3)];
  List<Color> wrColors = [Color(0xff08F2C3), Color(0xff00BFAF)];

  BuildContext context;
  ExploreViewModel(this.context) {
    onGetCustomerDashoard(context);
  }

  Future<void> onGetCustomerDashoard(BuildContext context) async {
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
    setBusy(false);
  }

  onClosingMoveCirculate(
    BuildContext context,
    VoidCallback stopLoading, {
    required num closingPoint,
    String type = 'Transfer',
  }) async {
    if (type == 'Transfer') {
      final resp = await apiClient.post(
        endPoint: 'closing/user-closing-request',
        request: getClosingRequest(closingPoint, null, type),
      );

      responseCheck(
        context,
        resp.status,
        stopLoading,
        error: resp.message,
        title: type,
      );
    }
  }

  Map<String, dynamic> getClosingRequest(
    num? transferAmount,
    num? rolloverAmount,
    String type,
  ) {
    return {
      'transfer_amount': transferAmount,
      'rollover_amount': rolloverAmount,
      'request_type': type,
    };
  }

  onClosingOutput(
    BuildContext context,
    VoidCallback stopLoading, {
    required num capital,
  }) async {
    if (outputPoints > capital) {
      showGenAlert(
        context,
        'Requested points should be less than or equal to Capital',
      );
      stopLoading();
      return;
    }
    if (outputPoints <= 0) {
      showGenAlert(context, 'Requested points should be greater than 0');
      stopLoading();
      return;
    }
    final req = {'withdrawal_amount': outputPoints};
    final resp = await apiClient.post(
      endPoint: 'closing/user-withdrawal-request',
      request: req,
    );
    responseCheck(
      context,
      resp.status,
      stopLoading,
      error: resp.message,
      title: 'Withdraw',
    );
  }

  void responseCheck(
    BuildContext context,
    String status,
    VoidCallback stopLoading, {
    String? error,
    required String title,
  }) {
    String tAmount = title == 'Withdraw' ? '$outputPoints' : '$transferPoints';
    String rAmount = '$rolloverPoints';
    transferPointsController.clear();
    rolloverPointsController.clear();
    outputPointsController.clear();
    transferPoints = 0;
    rolloverPoints = 0;
    outputPoints = 0;
    if (status == 'Ok') {
      AppRouter.push(
        context,
        ReceiptScreen(
          title: title,
          transferAmount:
              title == 'Transfer' ||
                  title == 'Transfer/Rollover' ||
                  title == 'Withdraw'
              ? Utils.parseAmount(tAmount)
              : null,
          rolloverAmount: title == 'Rollover' || title == 'Transfer/Rollover'
              ? Utils.parseAmount(rAmount)
              : null,
          description: title == 'Withdraw'
              ? 'The withdrawal amount, will be deposited into your Personal Account in the upcoming Closing period.'
              : title == 'Transfer'
              ? 'The funds will be deposited into your Personal Account prior to the 10th of this month.'
              : title == 'Rollover'
              ? 'The amount has been rolled over into your capital.'
              : 'The funds will be deposited into your Bank Account prior to the 10th of this month.',
        ),
      );
      context.showSuccessSnack('Request sent successfully');
    } else {
      showGenAlert(context, error ?? '');
    }
    stopLoading();
  }
}
