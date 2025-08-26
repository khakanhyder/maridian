import 'package:meridian/screens/home/dashboard/user_sub_manager/sub_managers/sub_managers_vm.dart';
import 'package:meridian/utils/imports.dart';

class SubManagersScreen extends StackedView<SubManagersViewModel> {
  const SubManagersScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    SubManagersViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'UM > Sub User Managers',
      formChild: Card(
        elevation: 0,

        child: viewModel.isBusy
            ? Center(child: const LoadingWidget())
            : Column(
                children: [
                  searchField(viewModel),
                  viewModel.isSearching
                      ? Padding(
                          padding: 20.padTop,
                          child: const LoadingWidget(),
                        )
                      : subManagers(viewModel),
                ],
              ),
      ),
    );
  }

  @override
  SubManagersViewModel viewModelBuilder(BuildContext context) {
    return SubManagersViewModel(context);
  }

  Widget subManagers(SubManagersViewModel viewModel) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      controller: viewModel.scrollController,
      padding: 16.padX,
      itemCount:
          viewModel.mySubManagers.length +
          (viewModel.page < viewModel.totalPages ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == viewModel.mySubManagers.length) {
          return viewModel.page < viewModel.totalPages
              ? Padding(padding: 8.padAll, child: const LoadingWidget(size: 32))
              : const SizedBox.shrink();
        }
        MySubManager myUser = viewModel.mySubManagers[index];
        return userListCell(context, myUser, viewModel);
      },
    );
  }

  Padding searchField(SubManagersViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: AppSearchField(
        label: 'Search',
        svgIconPath: 'assets/home/search.svg',
        onSearch: (v) => viewModel.onGetMySubManagers(search: v),
      ),
    );
  }

  Widget userListCell(
    BuildContext context,
    MySubManager mySubManager,
    SubManagersViewModel viewModel,
  ) {
    return Container(
      margin: 12.padBottom,
      padding: 1.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xffFBFCFD),
        ),
        child: Column(
          children: [
            idNACDRow(context, mySubManager),
            divider(),
            nameRow(context, mySubManager, viewModel),
            if (mySubManager.showActions) ...[divider()],
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: userActionCard(
                          context,
                          'SUM Capital',
                          'wallet-remove',
                          Utils.parseAmount(mySubManager.currentBalance ?? '0'),
                        ),
                      ),
                      8.spaceX,
                      Expanded(
                        child: userActionCard(
                          context,
                          'Withdrawal',
                          'profile-circle',
                          Utils.parseAmount(
                            mySubManager.totalWithdrawals ?? '0',
                          ),
                        ),
                      ),
                    ],
                  ),
                  8.spaceY,
                  Row(
                    children: [
                      Expanded(
                        child: userActionCard(
                          context,
                          'SUM Closing',
                          'wallet-remove',
                          Utils.parseAmount(mySubManager.totalClosing ?? '0'),
                        ),
                      ),
                      8.spaceX,
                      Expanded(
                        child: userActionCard(
                          context,
                          'User View',
                          'profile-circle',
                          Utils.parseAmount('${mySubManager.totalUsers ?? 0}'),
                          onTap: () {
                            AppRouter.push(
                              context,
                              UserManagerScreen(
                                subManagerId: mySubManager.userId,
                                subManagerName: mySubManager.name,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              crossFadeState: mySubManager.showActions
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 400),
            ),
          ],
        ),
      ),
    );
  }

  Widget nameRow(
    BuildContext context,
    MySubManager mySubManager,
    SubManagersViewModel viewModel,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          (mySubManager.name ?? '--').toTitleCase,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.style16W600.copyWith(
            fontSize: Utils.getResponsiveFontSize(
              context,
              maxFontSize: 20,
              minFontSize: 14,
            ),
          ),
        ),
        12.spaceX,
        GestureDetector(
          onTap: () {
            mySubManager.showActions = !mySubManager.showActions;
            viewModel.notifyListeners();
          },
          child: SvgPicture.asset(
            'assets/home/${mySubManager.showActions ? 'arrow_up' : 'arrow_down'}.svg',
          ),
        ),
      ],
    );
  }

  Widget idNACDRow(BuildContext context, MySubManager mySubManager) {
    return Row(
      children: [
        Container(
          padding: 6.padAll,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(100),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff656565).withOpacity(0.40),
                blurRadius: 1,
              ),
            ],
          ),
          child: SvgPicture.asset('assets/home/user.svg'),
        ),
        12.spaceX,
        Expanded(
          child: Text(
            mySubManager.username ?? '--',
            style: context.style20W500.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 18,
                minFontSize: 14,
              ),
            ),
          ),
        ),
        12.spaceX,

        Text(
          Utils.formateDateTimeStamp(mySubManager.enrollmentDate ?? 0),
          style: context.style16W600.copyWith(color: const Color(0xffADAEB0)),
        ),
      ],
    );
  }

  Widget userActionCard(
    BuildContext context,
    String title,
    String icon,
    String value, {
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          color: onTap != null
              ? AppColors.secondaryColor
              : const Color(0xffFBFCFD),
          gradient: onTap != null ? AppColors.gradient : null,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xff02246D).withOpacity(0.2)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.style14W600.copyWith(
                      color: onTap != null
                          ? Colors.white
                          : AppColors.primaryColor,
                    ),
                  ),
                  8.spaceY,
                  Text(
                    value,
                    style: context.style18W600.copyWith(
                      color: onTap != null ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              SvgPicture.asset('assets/home/arrow_container.svg'),
          ],
        ),
      ),
    );
  }

  Widget divider() {
    return Padding(
      padding: 6.padY,
      child: const Divider(thickness: 2, color: Color(0xffDDE8F0)),
    );
  }
}
