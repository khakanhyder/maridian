import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/last_input.dart';
import 'package:meridian/services/api_client.dart';

import '../../../../../../widgets/dialogs/alert_dialog.dart';

class LastDepositViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  List<LastDeposit> etries = [];
  BuildContext context;

  LastDepositViewModel(this.context) {
    fetchEntries();
  }

  fetchEntries() async {
    setBusy(true);
    final resp = await apiClient.get<LastDepositData>(
      endPoint: 'financial/user-deposits',
      request: {'per_page': 100},
      fromJson: LastDepositData.fromJson,
    );
    if (resp.status == 'Ok') {
      etries = resp.data?.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }
}
