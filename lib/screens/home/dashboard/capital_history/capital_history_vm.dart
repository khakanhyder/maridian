import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/widgets/date_range_picker/date_range_picker.dart';
import 'package:meridian/widgets/dialogs/alert_dialog.dart';

import '../../../../models/points_history.dart';
import '../../../../services/api_client.dart';

class CapitalHistoryViewModel extends BaseViewModel {
  final GlobalKey<SimpleDateRangePickerState> dateRangeKey =
      GlobalKey<SimpleDateRangePickerState>();

  List<CapitalHistory> capitalHistoryList = [];
  APIClient apiClient = APIClient();
  String? userId;
  int? fromDate;
  int? toDate;
  BuildContext context;
  bool isSubManager;

  CapitalHistoryViewModel(this.context, this.userId, this.isSubManager) {
    fetchCapitalHistory();
  }

  Future<void> fetchCapitalHistory() async {
    setBusy(true);
    Map<String, dynamic> req = {'per_page': 1000};
    if (fromDate != null && toDate != null) {
      req.addAll({'from_date': fromDate, 'to_date': toDate});
    }
    if (userId != null) {
      req.addAll({'user_id': userId});
    }
    final resp = await apiClient.get<CapitalHistoryData>(
      endPoint: isSubManager && userId != null
          ? 'financial/my-sub-user-capital-history'
          : userId != null
          ? 'financial/my-user-capital-history'
          : 'financial/user-capital-history',
      request: req,
      fromJson: CapitalHistoryData.fromJson,
    );
    if (resp.status == 'Ok') {
      capitalHistoryList = resp.data?.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? 'Unknown Error');
    }
    setBusy(false);
  }
}
