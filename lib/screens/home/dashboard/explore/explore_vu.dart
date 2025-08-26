import 'package:meridian/models/profile.dart';
import 'package:meridian/screens/home/dashboard/explore/explore_vm.dart';
import 'package:meridian/screens/home/dashboard/profile/view_profile/view_profile_vu.dart';
import 'package:meridian/screens/home/dashboard/received_points/received_points_vu.dart';
import 'package:meridian/screens/home/dashboard/security_setting/security_setting_vu.dart';
import 'package:meridian/utils/imports.dart';

class ExploreScreen extends StackedView<ExploreViewModel> {
  const ExploreScreen({
    super.key,
    required this.profile,
    this.userProfile,
    required this.customerDashboard,
    this.showActions = true,
  });
  final bool showActions;
  final Profile profile;
  final CustomerDashboard customerDashboard;
  final UserProfile? userProfile;

  @override
  Widget builder(
    BuildContext context,
    ExploreViewModel viewModel,
    Widget? child,
  ) {
    List<ExploreGridItem> exploregridItems = [
      ExploreGridItem(
        'assets/home/explore/direct-transfer.svg',
        'Direct\nTransfer',

        (viewModel.customerDashboard.isClosingRequested ?? false) &&
                viewModel.customerDashboard.isClosing!
            ? () => showGenAlert(
                context,
                'You have already created Request for this Closing',
              )
            : (viewModel.customerDashboard.isClosing ?? false)
            ? () {
                viewModel.transferPoints = Utils.parseAmountinNum(
                  viewModel.customerDashboard.closingPayment ?? '0',
                );
                viewModel.transferPointsController.text =
                    viewModel.transferPoints.toAmount;
                showCustomSheet(
                  context,
                  icon: 'dt',
                  title: 'Direct Transfer',
                  iconGradient: viewModel.dtColors,
                  points: Utils.parseAmountinNum(
                    viewModel.customerDashboard.closingPayment ?? '0',
                  ),
                  children: [
                    ClosingAppTextField(
                      controller: viewModel.transferPointsController,
                      readOnly: true,
                      label: 'Transfer',
                      onSaved: (v) {},
                    ),
                  ],
                  onSubmit: (stopLoading) {
                    viewModel.onClosingMoveCirculate(
                      context,
                      stopLoading,
                      closingPoint: Utils.parseAmountinNum(
                        viewModel.customerDashboard.closingPayment ?? '0',
                      ),
                    );
                  },
                ).then((v) {
                  viewModel.transferPointsController.clear();
                  viewModel.rolloverPointsController.clear();
                  viewModel.outputPointsController.clear();
                  viewModel.transferPoints = 0;
                  viewModel.rolloverPoints = 0;
                  viewModel.outputPoints = 0;
                });
              }
            : () => showAlert(context, 'Direct Transfer'),
      ),

      ExploreGridItem(
        'assets/home/explore/withdrawl-req.svg',
        'Withdraw\nRequest',
        (viewModel.customerDashboard.isWithdrawRequested ?? false) &&
                viewModel.customerDashboard.isClosing!
            ? () => showGenAlert(
                context,
                'You have already created Request for this Closing',
              )
            : (viewModel.customerDashboard.isWithdrawAllowed ?? false)
            ? () =>
                  showCustomSheet(
                    context,
                    icon: 'or',
                    title: 'Withdraw',
                    isOutputRequest: true,
                    iconGradient: viewModel.wrColors,
                    points: Utils.parseAmountinNum(
                      viewModel.customerDashboard.capital ?? '0',
                    ),
                    children: [
                      ClosingAppTextField(
                        controller: viewModel.outputPointsController,
                        label: 'Amount',
                        onSaved: (v) {
                          final raw = v?.replaceAll(',', '') ?? '0';
                          num input = num.tryParse(raw) ?? 0;
                          num max = Utils.parseAmountinNum(
                            viewModel.customerDashboard.capital ?? '0',
                          );

                          if (input > max) {
                            input = max;
                            viewModel.outputPointsController.text =
                                max.toAmount;
                          }

                          viewModel.outputPoints = input;
                        },
                      ),
                    ],
                    onSubmit: (stopLoading) {
                      viewModel.onClosingOutput(
                        context,
                        stopLoading,
                        capital: Utils.parseAmountinNum(
                          viewModel.customerDashboard.capital ?? '0',
                        ),
                      );
                    },
                  ).then((v) {
                    viewModel.transferPointsController.clear();
                    viewModel.rolloverPointsController.clear();
                    viewModel.outputPointsController.clear();
                    viewModel.transferPoints = 0;
                    viewModel.rolloverPoints = 0;
                    viewModel.outputPoints = 0;
                  })
            : () => showAlert(context, 'Withdraw'),
      ),
      ExploreGridItem(
        'assets/home/explore/capital-history.svg',
        'Capital\nHistory',
        () => AppRouter.push(context, CapitalHistoryScreen()),
      ),
      ExploreGridItem(
        'assets/home/explore/received-payment.svg',
        'Received\nPayment',
        () => AppRouter.push(
          context,
          ReceivedPointsScreen(
            joiningDate: Utils.formateDateTimeStamp(profile.enrollmentDate!),
          ),
        ),
      ),
      ExploreGridItem(
        'assets/home/explore/auto-rollover.svg',
        'Auto\nRollover',
        () => (customerDashboard.autoRollover ?? false)
            ? showAutoCirculateAlert(
                context,
                customerDashboard.autoRolloverClosing!,
                Utils.formateDateTimeStamp(
                  customerDashboard.autoRolloverOn ?? 0,
                  showtime: true,
                ),
                customerDashboard.autoRolloverRemainingClosing!,
              )
            : AppRouter.push(
                context,
                AutoRolloverScreen(userId: profile.userId!),
              ),
      ),
      ExploreGridItem(
        'assets/home/explore/closing-history.svg',
        'Closing\nHistory',
        () => AppRouter.push(context, const ClosingHistoryScreen()),
      ),
      ExploreGridItem(
        'assets/home/explore/closing-summary.svg',
        'Closing\nSummary',
        () => AppRouter.push(
          context,
          BimonthlyRationScreen(customerDashboard: customerDashboard),
        ),
      ),
      ExploreGridItem(
        'assets/home/explore/last-deposit.svg',
        'Last\nDeposit',
        () => AppRouter.push(context, const LastDepositScreen()),
      ),
      ExploreGridItem(
        'assets/home/explore/view-profile.svg',
        'View\nProfile',
        () => AppRouter.push(context, ViewProfileScreen()),
      ),
      ExploreGridItem(
        'assets/home/explore/update-profile.svg',
        'Update\nProfile',
        () => AppRouter.push(context, UpdateProfileScreen(profile: profile)),
      ),
      ExploreGridItem(
        'assets/home/explore/update-bank-detailds.svg',
        'Update Bank\nDetails',
        () =>
            AppRouter.push(context, UpdateBankDetailsScreen(profile: profile)),
      ),
      if (userProfile!.canManage! && userProfile!.isManager!)
        ExploreGridItem(
          'assets/home/explore/user-manger.svg',
          'User\nManager',
          () => AppRouter.push(context, const UserManagerScreen()),
        ),
      if ((userProfile!.canSubManage! && userProfile!.isManager!) ||
          (userProfile!.isSubManager! && userProfile!.canManage!))
        ExploreGridItem(
          'assets/home/explore/sub-user-manager.svg',
          'Sub User\nManager',
          () => AppRouter.push(
            context,
            userProfile!.isSubManager! && userProfile!.canManage!
                ? const UserManagerScreen(isSubManager: true)
                : const UserSubManagerScreen(),
          ),
        ),
      ExploreGridItem(
        'assets/home/explore/lock.svg',
        'Change\nPassword',
        () => AppRouter.push(context, ChangePasswordScreen(popScreen: true)),
      ),
      ExploreGridItem(
        'assets/home/explore/settings.svg',
        'Settings',
        () => AppRouter.push(context, SecuritySettingScreen()),
      ),
    ];

    return Container(
      padding: 20.padAll,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 40),
      decoration: BoxDecoration(
        color: Color(0xffF1F1F1),
        borderRadius: BorderRadius.circular(28),
      ),

      child: GridView.builder(
        padding: 0.padAll,
        itemCount: exploregridItems.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          childAspectRatio: 0.92,
          crossAxisCount: 3,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: exploregridItems[index].onTap,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    exploregridItems[index].icon,
                    fit: BoxFit.scaleDown,
                  ),
                  12.spaceY,
                  Text(
                    exploregridItems[index].title,
                    style: context.style14W400.copyWith(
                      fontSize: Utils.getResponsiveFontSize(
                        context,
                        maxFontSize: 14,
                        minFontSize: 12,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  ExploreViewModel viewModelBuilder(BuildContext context) {
    return ExploreViewModel(context);
  }
}

class ExploreGridItem {
  String icon;
  String title;
  void Function()? onTap;

  ExploreGridItem(this.icon, this.title, this.onTap);
}
