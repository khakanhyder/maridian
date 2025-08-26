import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/svg.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/constants/app_colors.dart';
import 'package:meridian/models/closing_points_history.dart';
import 'package:meridian/screens/home/dashboard/payment_history/payment_history_vm.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';
import 'package:meridian/widgets/buttons/buttons.dart';
import 'package:meridian/widgets/date_range_picker/date_range_picker.dart';
import 'package:meridian/widgets/loading.dart';

class ClosingHistoryScreen extends StackedView<ClosingHistoryViewModel> {
  const ClosingHistoryScreen({
    super.key,
    this.userId,
    this.isSubManager = false,
  });
  final String? userId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    ClosingHistoryViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Closing History',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 16.padX,
          child: Column(
            children: [
              20.spaceY,
              filterRow(viewModel),
              viewModel.isBusy
                  ? Padding(padding: 20.padTop, child: const LoadingWidget())
                  : Expanded(
                      child: ListView.builder(
                        padding: 20.padTop,
                        itemCount: viewModel.paymentHistory.length,
                        itemBuilder: (context, index) {
                          PaymentHistory cpHistory =
                              viewModel.paymentHistory[index];
                          return closingHistoryPointsCell(cpHistory, context);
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
  ClosingHistoryViewModel viewModelBuilder(BuildContext context) {
    return ClosingHistoryViewModel(userId, context, isSubManager);
  }

  Widget closingHistoryPointsCell(
    PaymentHistory cpHistory,
    BuildContext context,
  ) {
    return Container(
      padding: 1.padAll,
      margin: 12.padBottom,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xffFBFCFD),
        ),
        child: ExpansionTile(
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          expandedAlignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          backgroundColor: const Color(0xffFBFCFD),
          collapsedBackgroundColor: const Color(0xffFBFCFD),
          title: Text(
            num.parse(
              num.parse(cpHistory.closingPayment!).toStringAsFixed(0),
            ).toAmount,

            style: context.style20W600.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 24,
                minFontSize: 20,
              ),
            ),
          ),
          subtitle: Text(
            cpHistory.closingMonth!,
            style: context.style14W400.copyWith(color: Colors.grey[500]),
          ),
          iconColor: AppColors.primaryColor,
          collapsedIconColor: AppColors.primaryColor,
          leading: headingIcon('ranking'),
          childrenPadding: 16.padX,
          children: [
            divider(),
            12.spaceY,
            detailsRow(
              context,
              'move-1',
              'Transfer',
              Utils.parseAmount(cpHistory.transferAmount ?? '0'),
            ),
            8.spaceY,
            detailsRow(
              context,
              'circulate-1',
              'Rollover',
              Utils.parseAmount(cpHistory.rolloverAmount ?? '0'),
            ),
            8.spaceY,
            divider(),
            12.spaceY,
            statusDateRow(cpHistory, context),
            12.spaceY,
          ],
        ),
      ),
    );
  }

  Widget filterRow(ClosingHistoryViewModel viewModel) {
    return Row(
      children: [
        Expanded(
          child: SimpleDateRangePicker(
            key: viewModel.dateRangeKey,
            onDateRangeSelected: (from, to) {
              viewModel.fromDate = from;
              viewModel.toDate = to;
              viewModel.fetchPaymentHistory();
            },
          ),
        ),
        8.spaceX,
        ViewAllButton(
          onTap: () {
            viewModel.fromDate = null;
            viewModel.toDate = null;
            viewModel.dateRangeKey.currentState?.clearDateRange();
            viewModel.fetchPaymentHistory();
          },
        ),
      ],
    );
  }

  Widget statusDateRow(PaymentHistory cpHistory, BuildContext context) {
    return Row(
      children: [
        8.spaceX,
        Expanded(
          child: Text(Utils.formateDateTimeStamp(cpHistory.requestDate!)),
        ),
        Container(
          decoration: BoxDecoration(
            color: cpHistory.status == 'Pending'
                ? const Color(0xffFFEFD5)
                : const Color(0xffD9FFE2),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(
            cpHistory.status == 'Pending' ? 'PENDING' : 'ACCEPTED',
            style: context.style14W600.copyWith(
              color: cpHistory.status == 'Pending'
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
        // 8.spaceX,
        Expanded(
          child: Text(
            title,
            style: context.style20W500.copyWith(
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
              maxFontSize: 18,
              minFontSize: 14,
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
        padding: 8.padAll,
        child: SvgPicture.asset(
          'assets/home/history/$icon.svg',
          fit: BoxFit.fill,

          height: size,
          width: size,
        ),
      ),
    );
  }
}
