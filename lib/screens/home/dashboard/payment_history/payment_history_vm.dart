import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/closing_points_history.dart';
import 'package:meridian/services/api_client.dart';
import 'package:meridian/widgets/dialogs/alert_dialog.dart';

import '../../../../widgets/date_range_picker/date_range_picker.dart';

class ClosingHistoryViewModel extends BaseViewModel {
  final GlobalKey<SimpleDateRangePickerState> dateRangeKey =
      GlobalKey<SimpleDateRangePickerState>();

  List<PaymentHistory> paymentHistory = [];
  APIClient apiClient = APIClient();
  int? fromDate;
  int? toDate;
  String? userId;
  BuildContext context;
  bool isSubManager;

  ClosingHistoryViewModel(this.userId, this.context, this.isSubManager) {
    fetchPaymentHistory();
  }

  Future<void> fetchPaymentHistory() async {
    setBusy(true);
    Map<String, dynamic> req = {'per_page': 1000};
    if (fromDate != null && toDate != null) {
      req.addAll({'from_date': fromDate, 'to_date': toDate});
    }
    if (userId != null) {
      req.addAll({'user_id': userId});
    }
    final resp = await apiClient.get<PaymentHistoryData>(
      endPoint: isSubManager && userId != null
          ? 'financial/my-sub-user-payment-history'
          : userId != null
          ? 'financial/my-user-payment-history'
          : 'financial/user-payment-history',
      request: req,
      fromJson: PaymentHistoryData.fromJson,
    );
    if (resp.status == 'Ok') {
      paymentHistory = resp.data?.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? 'Unknown Error');
    }
    setBusy(false);
  }
}
