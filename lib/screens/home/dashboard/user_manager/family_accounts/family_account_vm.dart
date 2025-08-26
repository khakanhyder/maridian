import '../../../../../models/my_users.dart';
import '../../../../../models/profile.dart';
import '../../../../../utils/imports.dart';

class FamilyAccountViewModel extends BaseViewModel {
  APIClient apiClient = APIClient();
  BuildContext context;
  // String? subManagerId;
  FamilyAccountViewModel(this.context, this.subManagerId, this.isSubManager) {
    onGetMyUsers();
  }
  final ScrollController scrollController = ScrollController();
  String? subManagerId;
  bool isSubManager;
  MyUser? selectedUser;
  int totalRecords = 0;
  String acd = 'All';
  int page = 1;
  int perpage = 40;
  int totalPages = 0;
  List<Profile> referells = [];
  List<MyUser> users = [];

  // void onChangeUser(MyUser? value) => selectedUserId = value!;

  fetchReferrals({String selectedUserId = ''}) async {
    if (selectedUserId.isEmpty) {
      return;
    }
    setBusy(true);
    Map<String, dynamic> req = {'referral_id': selectedUserId};
    if (subManagerId != null) {
      req.addAll({'sub_manager_id': subManagerId});
    }
    final resp = await apiClient.get<ProfileData>(
        endPoint: subManagerId != null || isSubManager
            ? 'user/my-sub-user-referrals'
            : 'user/my-user-referrals',
        request: req,
        fromJson: ProfileData.fromJson);
    if (resp.status == 'Ok') {
      referells = resp.data!.records ?? [];
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }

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
      users.clear();
    }

    Map<String, dynamic> req = {
      'page': page,
      'per_page': perpage,
      'search': search,
      'acd': acd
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
      users.addAll(fetchedUsers);
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setBusy(false);
  }
}
