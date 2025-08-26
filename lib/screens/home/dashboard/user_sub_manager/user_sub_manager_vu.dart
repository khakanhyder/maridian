import 'package:meridian/screens/home/dashboard/user_manager/userlist/statement/statement_vu.dart';
import 'package:meridian/screens/home/dashboard/user_sub_manager/sub_managers/sub_managers_vu.dart';
import 'package:meridian/utils/imports.dart';

class UserSubManagerScreen extends StackedView<UserSubManagerViewModel> {
  const UserSubManagerScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    UserSubManagerViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'UM > Sub User Manager',
      formChild: Card(
        elevation: 0,
        child: viewModel.isBusy
            ? Center(child: const LoadingWidget())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    headingSections(context, viewModel),
                    // searchField(viewModel),
                    // viewModel.isSearching
                    //     ? const LoadingWidget()
                    //     : subManagers(viewModel),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  UserSubManagerViewModel viewModelBuilder(BuildContext context) {
    return UserSubManagerViewModel(context);
  }

  Widget headingCard(
    BuildContext context, {
    required String title,
    required String icon,
    required String value,
    bool showArrow = true,
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xffD9D9D9)),
        ),
        child: Padding(
          padding: 12.padAll,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: 8.padAll,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff656565).withOpacity(0.40),
                      blurRadius: 1,
                    ),
                  ],
                ),
                child: SvgPicture.asset('assets/home/$icon.svg'),
              ),
              16.spaceX,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.style16W600),
                    6.spaceY,
                    Text(value, style: context.style20W900),
                  ],
                ),
              ),
              if (showArrow)
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.secondaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset('assets/home/arrow_container.svg'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Container headingSections(
    BuildContext context,
    UserSubManagerViewModel viewModel,
  ) {
    return Container(
      margin: 16.padAll,
      padding: 1.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xffF5F6F6),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xffD9D9D9)),
        ),

        padding: 16.padAll,
        child: Column(
          children: [
            headingCard(
              context,
              title: 'SUM Capital Amount',
              icon: 'sub_capital_users',
              value: Utils.parseAmount(
                viewModel.myUserStats.totalCapital ?? '0',
              ),
              showArrow: false,
            ),
            12.spaceY,
            headingCard(
              context,
              title: 'Sub Users Managers',
              icon: 'sub_user_managers',
              value: '${viewModel.myUserStats.totalManagers}',
              onTap: () => AppRouter.push(context, SubManagersScreen()),
            ),
            12.spaceY,
            headingCard(
              context,
              title: 'CM / Deposit',
              icon: 'cm_withdraw',
              value: Utils.parseAmount(
                viewModel.myUserStats.totalDeposits ?? '0',
              ),
              onTap: () => AppRouter.push(
                context,
                const StatementScreen(
                  title: 'CM / Deposit Statemet',
                  endPoint: 'user-manager/my-sub-manager-deposit-statement',
                ),
              ),
            ),
            12.spaceY,
            headingCard(
              context,
              title: 'CM / Withdrawal',
              icon: 'cm_deposit',
              value: Utils.parseAmount(
                viewModel.myUserStats.totalWithdrawals ?? '0',
              ),
              onTap: () => AppRouter.push(
                context,
                const StatementScreen(
                  title: 'CM / Withdrawal Statemet',
                  endPoint: 'user-manager/my-sub-manager-withdraw-statement',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
