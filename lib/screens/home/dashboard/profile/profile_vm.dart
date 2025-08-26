import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/services/api_client.dart';

import '../../../../models/profile.dart';

class ProfileViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  Profile profile = Profile();
  String? userId;
  BuildContext context;
  ProfileViewModel(this.context, this.userId) {
    if (userId != null) {
      onGetUserProfile();
    } else {
      onGetProfile();
    }
  }
  onGetUserProfile() async {
    setBusy(true);
    final response = await apiClient.get<Profile>(
      endPoint: 'user/my-user-profile/$userId',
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

  onGetProfile() async {
    setBusy(true);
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
}
