import 'package:meridian/utils/imports.dart';
import 'package:meridian/widgets/blinking_dot/blinking_dot.dart';
import 'package:meridian/screens/home/dashboard/user_manager/family_accounts/family_account_vu.dart';
import 'package:meridian/screens/home/dashboard/user_manager/userlist/statement/statement_vu.dart';
import 'package:meridian/screens/home/dashboard/user_manager/userlist/userlist_vu.dart';
import 'package:meridian/screens/home/dashboard/user_manager/withdraw_requests/withdraw_request_vu.dart';

import 'user_manager_vm.dart';

class UserManagerScreen extends StackedView<UserManagerviewModel> {
  const UserManagerScreen({
    super.key,
    this.subManagerId,
    this.isSubManager = false,
    this.subManagerName,
  });
  final String? subManagerId;
  final String? subManagerName;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    UserManagerviewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: isSubManager && subManagerId == null
          ? 'Sub User Manager'
          : subManagerId != null
          ? 'SUM > $subManagerName'
          : 'User Manager',
      formChild: Card(
        elevation: 0,
        child: viewModel.isBusy
            ? Center(child: const LoadingWidget())
            : SingleChildScrollView(
                child: Padding(
                  padding: 12.padAll,
                  child: Column(
                    children: [
                      headerCard(context, viewModel),
                      12.spaceY,
                      optionsList(context, viewModel),
                      12.spaceY,
                      totalDepostWithdrawCards(context, viewModel),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  @override
  UserManagerviewModel viewModelBuilder(BuildContext context) {
    return UserManagerviewModel(context, subManagerId, isSubManager);
  }

  Container optionsList(BuildContext context, UserManagerviewModel viewModel) {
    return Container(
      padding: 1.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          color: const Color(0xffF5F6F6),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xffD9D9D9)),
        ),
        child: Column(
          children: [
            navigationCard(
              context,
              'User List',
              'User List',
              value: viewModel.myUserStats.totalUsers,
              isUserListCard: true,
              onTap: () => AppRouter.push(
                context,
                MyUserListScreen(
                  subManagerId: subManagerId,
                  isSubManager: isSubManager,
                ),
              ),
            ),
            navigationCard(
              context,
              subManagerId != null || isSubManager
                  ? 'SUM Transfer/Rollover'
                  : 'UM Transfer/Rollover',
              'UM transfer  Rollover',
              isHighLighted: viewModel.myUserStats.isCharges ?? false,
              onTap:
                  (viewModel.myUserStats.isChargeRequested ?? false) &&
                      viewModel.myUserStats.isCharges!
                  ? () => showGenAlert(
                      context,
                      'You have already created Request for this Closing',
                    )
                  : (viewModel.myUserStats.isCharges ?? false)
                  ? () {
                      num closingPoints = Utils.parseAmountinNum(
                        viewModel.myUserStats.managerCharges ?? '0',
                      );

                      showCustomSheet(
                        context,
                        icon: 'UM-request',
                        size: 28,
                        title: 'SUM Transfer / Rollover',
                        iconGradient: [Color(0xff0088FF), Color(0xffFF84FD)],
                        points: Utils.parseAmountinNum(
                          viewModel.myUserStats.managerCharges ?? '0',
                        ),
                        children: [
                          ClosingAppTextField(
                            controller: viewModel.transferPointsController,
                            label: 'Transfer',
                            onSaved: (v) {
                              final input = v?.replaceAll(',', '');
                              viewModel.transferPoints =
                                  num.tryParse(input!) ?? 0;
                              final difference =
                                  closingPoints - viewModel.transferPoints;

                              if (difference <= 0) {
                                viewModel.transferPointsController.text =
                                    closingPoints.toAmount;
                                viewModel.transferPointsController.selection =
                                    TextSelection.fromPosition(
                                      TextPosition(
                                        offset: viewModel
                                            .transferPointsController
                                            .text
                                            .length,
                                      ),
                                    );

                                viewModel.rolloverPointsController.text = '0';
                                viewModel.transferPoints = closingPoints;
                                viewModel.rolloverPoints = 0;
                              } else {
                                viewModel.rolloverPointsController.text =
                                    difference.toAmount;
                                viewModel.rolloverPoints = difference;
                              }
                            },
                          ),
                          20.spaceY,
                          ClosingAppTextField(
                            controller: viewModel.rolloverPointsController,
                            label: 'Rollover',
                            onSaved: (v) {
                              viewModel.rolloverPoints = num.parse(
                                (v ?? '0').replaceAll(',', ''),
                              );
                              num difference =
                                  closingPoints - viewModel.rolloverPoints;

                              if (difference <= 0) {
                                viewModel.rolloverPointsController.text =
                                    closingPoints.toAmount;
                                viewModel.transferPointsController.text = '0';
                                viewModel.rolloverPoints = closingPoints;
                                viewModel.transferPoints = 0;
                              } else {
                                viewModel.transferPointsController.text =
                                    difference.toAmount;
                                viewModel.transferPoints = difference;
                              }
                            },
                          ),
                        ],
                        onSubmit: (stopLoading) {
                          viewModel.onManagerChargesRequest(
                            context,
                            stopLoading,
                            closingPoint: Utils.parseAmountinNum(
                              viewModel.myUserStats.managerCharges ?? '0',
                            ),
                          );
                        },
                      ).then((v) {
                        viewModel.transferPointsController.clear();
                        viewModel.rolloverPointsController.clear();
                        viewModel.transferPoints = 0;
                        viewModel.rolloverPoints = 0;
                      });
                    }
                  : () => showAlert(context, 'SUM Transfer / Rollover'),
            ),
            navigationCard(context, 'User Deposits', 'User Add Amount'),
            navigationCard(
              context,
              'Withdraw Request',
              'Withdraw Request',
              value: int.parse(viewModel.myUserStats.withdrawalRequest ?? '0'),
              onTap: () => AppRouter.push(
                context,
                WithdrawRequestScreen(
                  subManagerId: subManagerId,
                  isSubManager: isSubManager,
                ),
              ),
            ),
            navigationCard(
              context,
              'Family Accounts',
              'Family Acounts',
              onTap: () => AppRouter.push(
                context,
                FamilyAccountScreen(
                  isSubManager: isSubManager,
                  subManagerId: subManagerId,
                ),
              ),
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget headerCard(BuildContext context, UserManagerviewModel viewModel) {
    return Container(
      padding: 20.padAll,
      decoration: BoxDecoration(
        color: const Color(0xffF5F6F6),
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: subManagerId != null
              ? [Color(0xffA7B5EF), Color(0xffFF007B)]
              : [Color(0xff7AA9EE), Color(0xff099BEE)],
        ),
      ),

      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Accumulated Capital',
                  style: context.style20W600.copyWith(color: Colors.white),
                ),
              ),
              12.spaceX,
              SvgPicture.asset('assets/home/points-arrow.svg'),
            ],
          ),
          // 8.spaceY,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: 6.padAll,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  'assets/home/star.svg',
                  color: AppColors.secondaryColor,
                ),
              ),
              12.spaceX,
              Text(
                Utils.parseAmount(
                  viewModel.myUserStats.accumulatedCapital ?? '0',
                ),
                style: context.style24W600.copyWith(
                  color: Colors.white,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 32,
                    minFontSize: 24,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget totalDepostWithdrawCards(
    BuildContext context,
    UserManagerviewModel viewModel,
  ) {
    return Row(
      children: [
        Expanded(
          child: addNwithdrawAmountCard(
            context,
            title: 'CM / Deposit',
            value: viewModel.myUserStats.userTotalDeposits ?? '0',
            icon: 'cm_deposit',
            onTap: () => AppRouter.push(
              context,
              StatementScreen(
                title: 'Deposit Statement',
                endPoint: subManagerId != null || isSubManager
                    ? 'user-manager/my-sub-user-deposit-statement'
                    : 'user-manager/my-user-deposit-statement',
                subManagerId: subManagerId,
              ),
            ),
          ),
        ),
        12.spaceX,
        Expanded(
          child: addNwithdrawAmountCard(
            context,
            title: 'CM / Withdraw',
            value: viewModel.myUserStats.userTotalWithdrawals ?? '0',
            icon: 'cm_withdraw',
            onTap: () => AppRouter.push(
              context,
              StatementScreen(
                title: 'Withdrawal Statement',
                endPoint: subManagerId != null || isSubManager
                    ? 'user-manager/my-sub-user-deposit-statement'
                    : 'user-manager/my-user-withdraw-statement',
                subManagerId: subManagerId,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget addNwithdrawAmountCard(
    BuildContext context, {
    required String title,
    required String value,
    required String icon,
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: 1.padAll,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: AppColors.gradientColors),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: 16.padAll,
          decoration: BoxDecoration(
            color: const Color(0xffF5F6F6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xffD9D9D9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset('assets/home/$icon.svg'),
                  SvgPicture.asset('assets/home/points-arrow.svg'),
                ],
              ),
              12.spaceY,
              Text(
                title,
                style: context.style18W600.copyWith(
                  color: AppColors.primaryColor,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 18,
                    minFontSize: 14,
                  ),
                ),
              ),
              4.spaceY,
              Text(
                Utils.parseAmount(value),
                style: context.style24W600.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 24,
                    minFontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget navigationCard(
    BuildContext context,
    String title,
    String icon, {
    int? value,
    bool isLast = false,
    bool isUserListCard = false,
    bool isHighLighted = false,
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: (isLast ? 0 : 12).padBottom,
        decoration: BoxDecoration(
          color: isUserListCard ? AppColors.secondaryColor : Colors.white,
          border: isUserListCard
              ? null
              : Border.all(color: const Color(0xffE5E5E5)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            SvgPicture.asset('assets/home/$icon.svg'),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.style16W600.copyWith(
                  color: isUserListCard ? Colors.white : Colors.black,
                ),
              ),
            ),
            if (value != null) badgeContainer(value, context),
            12.spaceX,
            if (isHighLighted) BlinkingRedDot(),
            SvgPicture.asset(
              'assets/home/arrow-forward.svg',
              color: isUserListCard ? Colors.white : AppColors.primaryColor,
            ),
            16.spaceX,
          ],
        ),
      ),
    );
  }

  Widget badgeContainer(int value, BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.secondaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '$value',
        // isUserListCard ? '1000':'600',
        textAlign: TextAlign.center,
        style: context.style12W600.copyWith(
          color: Colors.white,
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 18,
            minFontSize: 14,
          ),
        ),
      ),
    );
  }
}
