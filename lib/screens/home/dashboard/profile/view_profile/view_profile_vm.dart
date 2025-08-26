import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';

import '../../../../../models/profile.dart';
import '../../../../../services/api_client.dart';

class ViewProfileViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  BuildContext context;
  Profile profile = Profile();
  String? userId;
  bool isSubManager;
  void onSave(String? value) => value;
  ViewProfileViewModel(this.context, this.userId, this.isSubManager) {
    onGetUserProfile();
  }
  onGetUserProfile() async {
    setBusy(true);
    final response = await apiClient.get<Profile>(
        endPoint: isSubManager && userId != null
            ? 'user/my-sub-user-profile/$userId'
            : userId != null
                ? 'user/my-user-profile/$userId'
                : 'user/view-profile',
        fromJson: Profile.fromJson);
    if (response.status == 'Ok') {
      if (response.data != null) {
        profile = response.data!;
      }
    } else {
      context.showErrorSnack('${response.message}');
    }
    setBusy(false);
  }
}
