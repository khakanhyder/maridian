import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/services/api_client.dart';
import 'package:meridian/widgets/dialogs/alert_dialog.dart';

import '../../../../../models/my_users.dart';

class MyUserListViewModel extends BaseViewModel {
  final ScrollController scrollController = ScrollController();
  String? subManagerId;
  bool isSubManager;
  BuildContext context;
  APIClient apiClient = APIClient();
  int totalRecords = 0;
  String acd = 'All';
  int page = 1;
  int perpage = 40;
  int totalPages = 0;
  List<MyUser> myUsers = [];

  MyUserListViewModel(this.context, this.subManagerId, this.isSubManager) {
    onGetMyUsers();
  }

  // onGetMyUsers({String acd = 'All', String search = ''}) async {
  //   setBusy(true);
  //   final resp = await apiClient.get<MyUserList>(
  //       endPoint: 'user-manager/my-users',
  //       request: {
  //         'page': page,
  //         'per_page': perpage,
  //         'search': search,
  //         'acd': acd
  //       },
  //       fromJson: MyUserList.fromJson);
  //   if (resp.status == 'Ok') {
  //     if (resp.data != null) {
  //       totalRecords = resp.data!.count!;
  //       totalPages = resp.data!.pages!;
  //       myUsers = resp.data?.records ?? [];
  //     }
  //   } else {
  //     showGenAlert(context, resp.message ?? '--');
  //   }
  //   setBusy(false);
  // }

  onGetMyUsers({
    String selected = 'All',
    String search = '',
    bool loadMore = false,
  }) async {
    if (loadMore) {
      if (page >= totalPages) return; // no more pages
      page++;
    } else {
      setBusy(true);
      page = 1;
      myUsers.clear();
    }

    Map<String, dynamic> req = {
      'page': page,
      'per_page': perpage,
      'search': search,
      'acd': acd,
    };
    if (subManagerId != null) {
      req.addAll({'sub_manager_id': subManagerId});
    }

    final resp = await apiClient.get<MyUserList>(
      endPoint: isSubManager || subManagerId != null
          ? 'user-manager/my-sub-users'
          : 'user-manager/my-users',
      request: req,
      fromJson: MyUserList.fromJson,
    );

    if (resp.status == 'Ok' && resp.data != null) {
      totalRecords = resp.data!.count!;
      totalPages = resp.data!.pages!;
      final fetchedUsers = resp.data?.records ?? [];
      myUsers.addAll(fetchedUsers);
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }
}
