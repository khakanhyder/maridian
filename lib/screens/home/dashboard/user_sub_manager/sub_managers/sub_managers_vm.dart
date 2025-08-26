import 'package:meridian/utils/imports.dart';

class SubManagersViewModel extends BaseViewModel {
  final ScrollController scrollController = ScrollController();

  BuildContext context;
  APIClient apiClient = APIClient();
  int totalRecords = 0;
  String acd = 'All';
  int page = 1;
  int perpage = 40;
  int totalPages = 0;
  bool isSearching = false;
  List<MySubManager> mySubManagers = [];
  MySubManagerStats myUserStats = MySubManagerStats();

  SubManagersViewModel(this.context) {
    onGetMySubManagers();
  }

  onGetMySubManagers({
    String selected = 'All',
    String search = '',
    bool loadMore = false,
  }) async {
    if (loadMore) {
      if (page >= totalPages) return;
      page++;
    } else {
      setSearching(true);
      page = 1;
      mySubManagers.clear();
    }

    final resp = await apiClient.get<MySubManagerData>(
      endPoint: 'user-manager/my-sub-managers',
      request: {
        'page': page,
        'per_page': perpage,
        'search': search,
        // 'acd': acd
      },
      fromJson: MySubManagerData.fromJson,
    );

    if (resp.status == 'Ok' && resp.data != null) {
      totalRecords = resp.data!.count!;
      totalPages = resp.data!.pages!;
      final fetchedUsers = resp.data?.records ?? [];
      mySubManagers.addAll(fetchedUsers);
    } else {
      showGenAlert(context, resp.message ?? '--');
    }
    setSearching(false);
    setBusy(false);
  }

  setSearching(bool isBusy) {
    isSearching = isBusy;
    notifyListeners();
  }
}
