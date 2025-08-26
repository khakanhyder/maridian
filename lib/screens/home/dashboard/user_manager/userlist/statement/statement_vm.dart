import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/statement.dart';
import 'package:meridian/services/api_client.dart';

import '../../../../../../widgets/dialogs/alert_dialog.dart';

class StatementViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  List<StatementEntry> etries = [];
  BuildContext context;
  String? subManagerId;
  String endpoint;
  StatementViewModel(this.context, this.endpoint, this.subManagerId) {
    fetchEntries();
  }

  fetchEntries() async {
    setBusy(true);
    final resp = await apiClient.get<Statement>(
      endPoint: endpoint,
      request: subManagerId != null ? {'sub_manager_id': subManagerId} : {},
      fromJson: Statement.fromJson,
    );
    if (resp.status == 'Ok') {
      etries = resp.data?.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }
}
