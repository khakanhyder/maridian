import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/services/api_client.dart';
import 'package:meridian/widgets/dialogs/alert_dialog.dart';

class ConfirmationViewModel extends BaseViewModel {
  BuildContext context;
  APIClient apiClient = APIClient();

  ConfirmationViewModel(this.context);
  onCreateAutoCirculate(num closing) async {
    setBusy(true);
    final req = {
      "request_date": DateTime.now().millisecondsSinceEpoch,
      "rollover_closing": closing,
    };

    final resp = await apiClient.post(
      endPoint: 'auto-rollover/user-auto-rollover-request',
      request: req,
    );
    if (resp.status == 'Ok') {
      context.pop();
      context.pop();
    } else {
      showGenAlert(context, resp.message ?? 'Unknown Error');
    }
    setBusy(false);
  }
}
