import 'package:meridian/screens/home/dashboard/receipt.vu.dart';
import 'package:meridian/utils/imports.dart';
import 'package:meridian/widgets/graph/graph.dart';

import '../../../models/profile.dart';

class DashboardViewModel extends BaseViewModel {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  CustomerDashboard customerDashboard = CustomerDashboard();

  AppPreferences preferences = AppPreferences();
  Profile profile = Profile();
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

  List<Color> trColors = [Color(0xff0088FF), Color(0xff052138)];
  List<Color> dtColors = [Color(0xffA069FF), Color(0xff1177A3)];
  List<Color> drColors = [Color(0xffA7B5EF), Color(0xffFF007B)];
  List<Color> wrColors = [Color(0xff08F2C3), Color(0xff00BFAF)];

  final sample = <SalesPoint>[
    SalesPoint('Jan-Feb', 120, color: Color(0xff0078B7)),
    SalesPoint('Mar-Apr', 72, color: Color(0xff0078B7)),
    SalesPoint('May-Jun', 60, color: Color(0xff0078B7)),
    SalesPoint('Jul-Aug', 39, color: Color(0xff0078B7)),
    SalesPoint('Sep-Oct', 59, color: Color(0xff0078B7)),
    SalesPoint('Nov-Dec', 40, color: Color(0xff0078B7)),
  ];
  final sample2 = <SalesPoint>[
    SalesPoint('Jan-Feb', 62, color: Color(0xff00B4D7)),
    SalesPoint('Mar-Apr', 40, color: Color(0xff00B4D7)),
    SalesPoint('May-Jun', 27, color: Color(0xff00B4D7)),
    SalesPoint('Jul-Aug', 12, color: Color(0xff00B4D7)),
    SalesPoint('Sep-Oct', 100, color: Color(0xff00B4D7)),
    SalesPoint('Nov-Dec', 80, color: Color(0xff00B4D7)),
  ];
  final sample3 = <SalesPoint>[
    SalesPoint('Jan-Feb', 32, color: Color(0xff91E0EF)),
    SalesPoint('Mar-Apr', 20, color: Color(0xff91E0EF)),
    SalesPoint('May-Jun', 13, color: Color(0xff91E0EF)),
    SalesPoint('Jul-Aug', 6, color: Color(0xff91E0EF)),
    SalesPoint('Sep-Oct', 50, color: Color(0xff91E0EF)),
    SalesPoint('Nov-Dec', 80, color: Color(0xff91E0EF)),
  ];

  BuildContext context;
  DashboardViewModel(this.context) {
    onGetCustomerDashoard(context);
  }

  void toggleShowBalance() {
    showBalance = !showBalance;
    notifyListeners();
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
        // customerDashboard.closingPayment = '687266384';
        // customerDashboard.capital = '78623473';
        // customerDashboard.isClosing = true;
        // customerDashboard.isWithdrawAllowed = true;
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

  onClosingMoveCirculate(
    BuildContext context,
    VoidCallback stopLoading, {
    required num closingPoint,
    String type = 'Transfer',
  }) async {
    if (type == 'Transfer - Rollover') {
      if (transferPoints + rolloverPoints != closingPoint) {
        showGenAlert(
          context,
          'Transfer and Rollover payment should be equal to closing payment',
        );
        stopLoading();
        return;
      }
      final resp = await apiClient.post(
        endPoint: 'closing/user-closing-request',
        request: getClosingRequest(transferPoints, rolloverPoints, type),
      );
      responseCheck(
        context,
        resp.status,
        stopLoading,
        error: resp.message,
        title: 'Transfer/Rollover',
      );
    } else if (type == 'Transfer') {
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
    } else if (type == 'Rollover') {
      final resp = await apiClient.post(
        endPoint: 'closing/user-closing-request',
        request: getClosingRequest(null, closingPoint, type),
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
