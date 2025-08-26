import 'package:meridian/models/withdraw_requests.dart';
import 'package:meridian/screens/home/dashboard/user_manager/withdraw_requests/withdraw_request_vm.dart';
import 'package:meridian/utils/imports.dart';

class WithdrawRequestScreen extends StackedView<WithdrawRequestViewModel> {
  const WithdrawRequestScreen({
    super.key,
    this.subManagerId,
    this.isSubManager = false,
  });
  final String? subManagerId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    WithdrawRequestViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Withdraw Requests',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 16.padX,
          child: Column(
            children: [
              AppSearchField(
                label: 'Search',
                svgIconPath: 'assets/home/search.svg',
                onSearch: (v) {
                  viewModel.fetchWithdrawRequests(search: v);
                },
              ),
              viewModel.isBusy
                  ? Padding(padding: 20.padTop, child: const LoadingWidget())
                  : Expanded(
                      child: ListView.builder(
                        padding: 20.padTop,
                        itemCount: viewModel.withdrawRequests.length,
                        itemBuilder: (context, index) {
                          WithdrawRequest cpHistory =
                              viewModel.withdrawRequests[index];
                          return withdrawlRequestCell(context, cpHistory);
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
  WithdrawRequestViewModel viewModelBuilder(BuildContext context) {
    return WithdrawRequestViewModel(context, isSubManager, subManagerId);
  }

  Widget withdrawlRequestCell(
    BuildContext context,
    WithdrawRequest withdrawRequest,
  ) {
    return Padding(
      padding: 12.padBottom,
      child: Container(
        padding: 1.padAll,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: AppColors.gradientColors),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: const Color(0xffF6FCFF),
            //  const Color(0xffFBFCFD),
          ),
          child: ExpansionTile(
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            expandedAlignment: Alignment.centerLeft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            backgroundColor: const Color(0xffF6FCFF),
            collapsedBackgroundColor: const Color(0xffF6FCFF),
            title: Row(
              children: [
                headingIcon('sub_capital_users', size: 20),
                8.spaceX,
                Text(
                  withdrawRequest.username ?? '--',

                  style: context.style20W600.copyWith(
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 16,
                      minFontSize: 14,
                    ),
                  ),
                ),
                8.spaceX,
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      (withdrawRequest.name ?? '--').toTitleCase,

                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.style18W600.copyWith(
                        fontSize: Utils.getResponsiveFontSize(
                          context,
                          maxFontSize: 16,
                          minFontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            iconColor: AppColors.primaryColor,
            collapsedIconColor: AppColors.primaryColor,
            // leading: headingIcon('sub_capital_users', size: 20),
            childrenPadding: 16.padX,
            children: [
              divider(),
              12.spaceY,
              detailsRow(
                context,
                'move-1',
                'Amount',
                Utils.parseAmount(withdrawRequest.withdrawalAmount ?? '0'),
              ),
              8.spaceY,
              divider(),
              12.spaceY,
              statusDateRow(withdrawRequest, context),
              12.spaceY,
            ],
          ),
        ),
      ),
    );
  }

  Widget statusDateRow(WithdrawRequest withDrawRequest, BuildContext context) {
    return Row(
      children: [
        8.spaceX,
        Expanded(
          child: Text(Utils.formateDateTimeStamp(withDrawRequest.requestDate!)),
        ),
        Container(
          decoration: BoxDecoration(
            color: withDrawRequest.status == 'Pending'
                ? const Color(0xffFFEFD5)
                : const Color(0xffD9FFE2),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(
            withDrawRequest.status == 'Pending' ? 'PENDING' : 'ACCEPTED',
            style: context.style14W600.copyWith(
              color: withDrawRequest.status == 'Pending'
                  ? const Color(0xffED5901)
                  : const Color(0xff00B22A),
            ),
          ),
        ),
      ],
    );
  }

  Widget divider() {
    return const Divider(color: Color(0xffDDE8F0), height: 2);
  }

  Widget detailsRow(
    BuildContext context,
    String icon,
    String title,
    String value,
  ) {
    return Row(
      children: [
        // headingIcon(icon, size: 16),
        8.spaceX,
        Expanded(
          child: Text(
            title,
            style: context.style20W600.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 18,
                minFontSize: 14,
              ),
            ),
          ),
        ),
        Text(
          value,
          style: context.style20W600.copyWith(
            fontSize: Utils.getResponsiveFontSize(
              context,
              maxFontSize: 22,
              minFontSize: 18,
            ),
          ),
        ),
      ],
    );
  }

  Widget headingIcon(String icon, {double? size}) {
    return Card(
      shape: const CircleBorder(),
      elevation: 2,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: 6.padAll,
        child: SvgPicture.asset(
          'assets/home/$icon.svg',
          color: AppColors.secondaryColor,
          height: size,
          width: size,
        ),
      ),
    );
  }
}
