import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/received_points.dart';
import 'package:meridian/services/api_client.dart';

import '../../../../widgets/dialogs/alert_dialog.dart';

class ReceivedPointsViewModel extends BaseViewModel {
  ReceivedPoints receivedPoints = ReceivedPoints();
  APIClient apiClient = APIClient();
  BuildContext context;
  String? userId;
  bool isSubManager;

  ReceivedPointsViewModel(this.context, this.userId, this.isSubManager) {
    fetchReceivedPoints();
  }

  Future<void> fetchReceivedPoints({String duration = 'All'}) async {
    setBusy(true);
    Map<String, dynamic> req = {'duration': duration};

    if (userId != null) {
      req.addAll({'user_id': userId});
    }

    final resp = await apiClient.get<ReceivedPoints>(
      endPoint: isSubManager && userId != null
          ? 'financial/my-sub-user-received-payment'
          : userId != null
          ? 'financial/my-user-received-payment'
          : 'financial/user-received-payment',
      request: req,
      fromJson: ReceivedPoints.fromJson,
    );
    if (resp.status == 'Ok') {
      receivedPoints = resp.data!;
    } else {
      showGenAlert(context, resp.message ?? 'Unknown Error');
    }
    setBusy(false);
  }
}
