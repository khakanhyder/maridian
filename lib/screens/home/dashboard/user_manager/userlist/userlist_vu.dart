import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/constants/app_colors.dart';
import 'package:meridian/models/my_users.dart';
import 'package:meridian/screens/home/dashboard/capital_history/capital_history_vu.dart';
import 'package:meridian/screens/home/dashboard/user_manager/userlist/userlist_vm.dart';
import 'package:meridian/screens/home/dashboard/payment_history/payment_history_vu.dart';
import 'package:meridian/screens/home/dashboard/profile/view_profile/view_profile_vu.dart';
import 'package:meridian/screens/home/dashboard/received_points/received_points_vu.dart';
import 'package:meridian/utils/app_router.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';
import 'package:meridian/widgets/fields/search_field.dart';
import 'package:meridian/widgets/filter/filters.dart';
import 'package:meridian/widgets/loading.dart';

import '../../../../../utils/utils.dart';
import 'ref_user/ref_user_vu.dart';

class MyUserListScreen extends StackedView<MyUserListViewModel> {
  const MyUserListScreen({
    super.key,
    this.subManagerId,
    this.isSubManager = false,
  });
  final String? subManagerId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    MyUserListViewModel viewModel,
    Widget? child,
  ) {
    viewModel.scrollController.addListener(() {
      if (viewModel.scrollController.position.pixels >=
              viewModel.scrollController.position.maxScrollExtent - 100 &&
          !viewModel.isBusy) {
        viewModel.onGetMyUsers(loadMore: true);
      }
    });
    return HomeBackGroundWidget(
      title: 'User List',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 12.padAll,
          child: Column(
            children: [
              AppSearchField(
                label: 'Search',
                svgIconPath: 'assets/home/search.svg',
                onSearch: (v) => viewModel.onGetMyUsers(search: v),
              ),
              FilterBar(
                onGetFilter: (selected) {
                  viewModel.acd = selected;
                  viewModel.onGetMyUsers();
                  debugPrint('Selected : ${viewModel.acd}');
                },
              ),
              12.spaceY,
              viewModel.isBusy
                  ? const LoadingWidget()
                  : Expanded(
                      child: ListView.builder(
                        controller: viewModel.scrollController,
                        padding: EdgeInsets.zero,
                        itemCount:
                            viewModel.myUsers.length +
                            (viewModel.page < viewModel.totalPages ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == viewModel.myUsers.length) {
                            return const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          MyUser myUser = viewModel.myUsers[index];
                          return userListCell(context, myUser, viewModel);
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  MyUserListViewModel viewModelBuilder(BuildContext context) {
    return MyUserListViewModel(context, subManagerId, isSubManager);
  }

  Widget userListCell(
    BuildContext context,
    MyUser myUser,
    MyUserListViewModel viewModel,
  ) {
    return Container(
      padding: 1.padAll,
      margin: 16.padBottom,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(20.0),
          color: const Color(0xffFBFCFD),
        ),
        child: Column(
          children: [
            idNnameRow(myUser, context),
            4.spaceY,
            divider(),
            4.spaceY,
            capitalRow(context, myUser),
            4.spaceY,
            divider(),
            4.spaceY,
            refNDateRow(context, myUser, viewModel),
            if (myUser.showActions) 12.spaceY,
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    userActionCard(
                      context,
                      'Closing\nPayment',
                      'wallet-remove',
                      onTap: () => AppRouter.push(
                        context,
                        ClosingHistoryScreen(
                          userId: myUser.userId,
                          isSubManager: isSubManager,
                        ),
                      ),
                    ),
                    userActionCard(
                      context,
                      'View\nProfile',
                      'profile-circle',
                      onTap: () {
                        AppRouter.push(
                          context,
                          ViewProfileScreen(
                            userId: myUser.userId,
                            isSubManager: isSubManager,
                          ),
                        );
                      },
                    ),
                    userActionCard(
                      context,
                      'Capital\nHistory',
                      'document',
                      onTap: () => AppRouter.push(
                        context,
                        CapitalHistoryScreen(
                          userId: myUser.userId,
                          isSubManager: isSubManager,
                        ),
                      ),
                    ),
                    userActionCard(
                      context,
                      'Total\nReceived',
                      'wallet-minus',
                      onTap: () => AppRouter.push(
                        context,
                        ReceivedPointsScreen(
                          joiningDate: Utils.formateDateTimeStamp(
                            myUser.enrollmentDate ?? 0,
                          ),
                          userId: myUser.userId,
                          isSubManager: isSubManager,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              crossFadeState: myUser.showActions
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 400),
            ),
          ],
        ),
      ),
    );
  }

  Widget refNDateRow(
    BuildContext context,
    MyUser myUser,
    MyUserListViewModel viewModel,
  ) {
    return Row(
      children: [
        InkWell(
          onTap: myUser.referralName != null
              ? () => showRefAlert(
                  context,
                  Referece(
                    myUser.referralName ?? '--',
                    myUser.referralMobile ?? '--',
                    myUser.referralRelationship ?? '--',
                    Utils.formateDateTimeStamp(
                      myUser.referralEnrollmentDate ?? 0,
                    ),
                  ),
                )
              : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xffE0E0E0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text('Ref / ID'),
          ),
        ),
        const Spacer(),
        // Text(
        //   'ACD',
        //   style: context.style16W600,
        // ),
        4.spaceX,
        Text(
          Utils.formateDateTimeStamp(myUser.enrollmentDate ?? 0),
          style: context.style16W600.copyWith(color: const Color(0xffADAEB0)),
        ),
        8.spaceX,
        GestureDetector(
          onTap: () {
            myUser.showActions = !myUser.showActions;
            viewModel.notifyListeners();
          },
          child: SvgPicture.asset(
            'assets/home/${myUser.showActions ? 'arrow_up' : 'arrow_down'}.svg',
          ),
        ),
      ],
    );
  }

  Widget capitalRow(BuildContext context, MyUser myUser) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Capital',
          style: context.style18W500.copyWith(color: AppColors.primaryColor),
        ),
        12.spaceX,
        Text(
          Utils.parseAmount(myUser.currentBalance ?? '0'),
          overflow: TextOverflow.ellipsis,
          style: context.style24W600,
        ),
      ],
    );
  }

  Widget idNnameRow(MyUser myUser, BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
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
        Text(
          myUser.username ?? '--',
          style: context.style20W500.copyWith(
            fontSize: Utils.getResponsiveFontSize(
              context,
              maxFontSize: 18,
              minFontSize: 14,
            ),
          ),
        ),
        12.spaceX,
        Flexible(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              (myUser.name ?? '--').toTitleCase,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.style16W600.copyWith(
                color: AppColors.primaryColor,
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 20,
                  minFontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget nameCard(MyUser myUser, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.secondaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        myUser.name ?? '--',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.style16W600.copyWith(
          color: Colors.white,
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 16,
            minFontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget userActionCard(
    BuildContext context,
    String title,
    String icon, {
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: 8.padRight,
        padding: 12.padAll,
        constraints: const BoxConstraints(minWidth: 68),
        decoration: BoxDecoration(
          color: const Color(0xffFBFCFD),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xff02246D).withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              'assets/home/$icon.svg',
              color: AppColors.primaryColor,
            ),
            8.spaceY,
            Text(title, style: context.style12W500),
          ],
        ),
      ),
    );
  }

  Widget divider() {
    return const Divider(thickness: 2, color: Color(0xffDDE8F0));
  }
}
