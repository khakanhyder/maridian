import 'package:meridian/screens/home/dashboard/user_manager/family_accounts/family_account_vm.dart';
import 'package:meridian/utils/imports.dart';

class FamilyAccountScreen extends StackedView<FamilyAccountViewModel> {
  const FamilyAccountScreen({
    super.key,
    this.subManagerId,
    this.isSubManager = false,
  });
  final String? subManagerId;
  final bool isSubManager;
  @override
  Widget builder(
    BuildContext context,
    FamilyAccountViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Family Account',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 12.padAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    constraints: BoxConstraints(
                      maxHeight: context.kHeight / 1.5,
                      maxWidth: context.kWidth,
                    ),
                    backgroundColor: Colors.transparent,
                    builder: (_) {
                      viewModel.scrollController.addListener(() {
                        if (viewModel.scrollController.position.pixels >=
                            viewModel
                                    .scrollController
                                    .position
                                    .maxScrollExtent -
                                200) {
                          if (!viewModel.isBusy) {
                            viewModel.onGetMyUsers(loadMore: true);
                          }
                        }
                      });
                      return UsersBottomSheet(viewModel: viewModel);
                    },
                  );
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.buttonBGColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      20.spaceX,
                      Expanded(
                        child: Text(
                          viewModel.selectedUser != null
                              ? viewModel.selectedUser!.name!.toTitleCase
                              : 'Select User',
                          style: context.style18W600.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      12.spaceX,
                      SvgPicture.asset(
                        'assets/home/arrow_down.svg',
                        color: Colors.white,
                      ),
                      12.spaceX,
                    ],
                  ),
                ),
              ),
              20.spaceY,
              Padding(
                padding: 20.padX,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        'User ID',
                        style: context.style16W600.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                      ),
                    ),
                    20.spaceX,
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Name',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.style16W600.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                      ),
                    ),
                    20.spaceX,
                    Text(
                      'Relation',
                      style: context.style16W600.copyWith(
                        color: AppColors.secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              8.spaceY,
              divider(clr: const Color(0xff005C90)),
              12.spaceY,
              viewModel.isBusy
                  ? const Center(child: LoadingWidget())
                  : Expanded(
                      child: ListView.builder(
                        padding: 0.padAll,
                        itemCount: viewModel.referells.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        viewModel.referells[index].username ??
                                            '--',
                                        style: context.style14W600,
                                      ),
                                    ),
                                    20.spaceX,
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        viewModel.referells[index].name ?? '--',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: context.style16W600,
                                      ),
                                    ),
                                    20.spaceX,
                                    Text(
                                      viewModel
                                              .referells[index]
                                              .referralRelationship ??
                                          '--',
                                      style: context.style14W600,
                                    ),
                                  ],
                                ),
                              ),
                              divider(),
                            ],
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget usersBottomSheet(FamilyAccountViewModel viewModel) {
    return Container(
      padding: 16.padAll,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      margin: 0.padAll,
      child: Column(
        children: [
          AppSearchField(
            label: 'Search User',
            svgIconPath: 'assets/home/search.svg',
            onSearch: (v) {
              viewModel.onGetMyUsers(search: v);
            },
          ),
          16.spaceY,
          viewModel.isBusy
              ? const LoadingWidget()
              : Expanded(
                  child: Builder(
                    builder: (context) {
                      return ListView.builder(
                        controller: viewModel.scrollController,
                        padding: 0.padAll,
                        itemCount:
                            viewModel.users.length +
                            (viewModel.page < viewModel.totalPages ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == viewModel.users.length) {
                            return viewModel.page < viewModel.totalPages
                                ? Padding(
                                    padding: 8.padAll,
                                    child: const LoadingWidget(size: 32),
                                  )
                                : const SizedBox.shrink();
                          }
                          return InkWell(
                            onTap: () {
                              viewModel.selectedUser = viewModel.users[index];
                              context.pop();
                              viewModel.fetchReferrals(
                                selectedUserId:
                                    viewModel.selectedUser?.userId ?? '',
                              );
                            },
                            child: Container(
                              margin: 12.padBottom,
                              padding: 16.padAll,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(
                                    0xff02246D,
                                  ).withOpacity(0.15),
                                ),
                                borderRadius: BorderRadius.circular(12.0),
                                color: const Color(0xffF6FCFF),
                                //  const Color(0xffFBFCFD),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    viewModel.users[index].username ?? '--',
                                    style: context.style14W800,
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        viewModel.users[index].name ?? '--',
                                        style: context.style16W800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  @override
  FamilyAccountViewModel viewModelBuilder(BuildContext context) {
    return FamilyAccountViewModel(context, subManagerId, isSubManager);
  }

  Widget divider({Color? clr}) {
    return Divider(thickness: 1.5, color: clr ?? const Color(0xffDFDFDF));
  }
}

class UsersBottomSheet extends StatefulWidget {
  final FamilyAccountViewModel viewModel;

  const UsersBottomSheet({super.key, required this.viewModel});

  @override
  _UsersBottomSheetState createState() => _UsersBottomSheetState();
}

class _UsersBottomSheetState extends State<UsersBottomSheet> {
  @override
  void initState() {
    super.initState();
    // Add a listener for changes in viewModel
    widget.viewModel.addListener(_onViewModelChange);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onViewModelChange);
    super.dispose();
  }

  // Callback to handle state changes
  void _onViewModelChange() {
    if (mounted) {
      setState(() {}); // Rebuild the bottom sheet when isBusy changes
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 16.padAll,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      margin: 0.padAll,
      child: Column(
        children: [
          AppSearchField(
            label: 'Search User',
            svgIconPath: 'assets/home/search.svg',
            onSearch: (v) {
              widget.viewModel.onGetMyUsers(search: v);
            },
          ),
          16.spaceY,
          widget.viewModel.isBusy
              ? const LoadingWidget()
              : Expanded(
                  child: ListView.builder(
                    controller: widget.viewModel.scrollController,
                    padding: 0.padAll,
                    itemCount:
                        widget.viewModel.users.length +
                        (widget.viewModel.page < widget.viewModel.totalPages
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {
                      if (index == widget.viewModel.users.length) {
                        return widget.viewModel.page <
                                widget.viewModel.totalPages
                            ? Padding(
                                padding: 8.padAll,
                                child: const LoadingWidget(size: 32),
                              )
                            : const SizedBox.shrink();
                      }
                      return InkWell(
                        onTap: () {
                          widget.viewModel.selectedUser =
                              widget.viewModel.users[index];
                          Navigator.pop(context);
                          widget.viewModel.fetchReferrals(
                            selectedUserId:
                                widget.viewModel.selectedUser?.userId ?? '',
                          );
                        },
                        child: Container(
                          margin: 12.padBottom,
                          padding: 16.padAll,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xff02246D).withOpacity(0.15),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            color: const Color(0xffF6FCFF),
                          ),
                          child: Row(
                            children: [
                              Text(
                                widget.viewModel.users[index].username ?? '--',
                                style: context.style14W800,
                              ),
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    widget.viewModel.users[index].name ?? '--',
                                    style: context.style16W800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
