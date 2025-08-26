import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/points_history.dart';
import 'package:meridian/screens/home/dashboard/capital_history/capital_history_vm.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/buttons/buttons.dart';
import 'package:meridian/widgets/loading.dart';

import '../../../../constants/app_colors.dart';
import '../../../../widgets/background_widget/background_widget.dart';
import '../../../../widgets/date_range_picker/date_range_picker.dart';

class CapitalHistoryScreen extends StackedView<CapitalHistoryViewModel> {
  const CapitalHistoryScreen({
    super.key,
    this.userId,
    this.isSubManager = false,
  });
  final String? userId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    CapitalHistoryViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Capital History',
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
                        itemCount: viewModel.capitalHistoryList.length,
                        itemBuilder: (context, index) {
                          CapitalHistory cpHistory =
                              viewModel.capitalHistoryList[index];
                          return capitalHistoryCell(cpHistory, context);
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
  CapitalHistoryViewModel viewModelBuilder(BuildContext context) {
    return CapitalHistoryViewModel(context, userId, isSubManager);
  }

  Widget filterRow(CapitalHistoryViewModel viewModel) {
    return Row(
      children: [
        Expanded(
          child: SimpleDateRangePicker(
            key: viewModel.dateRangeKey,
            onDateRangeSelected: (from, to) {
              viewModel.fromDate = from;
              viewModel.toDate = to;
              viewModel.fetchCapitalHistory();
            },
          ),
        ),
        8.spaceX,
        ViewAllButton(
          onTap: () {
            viewModel.fromDate = null;
            viewModel.toDate = null;
            viewModel.dateRangeKey.currentState?.clearDateRange();
            viewModel.fetchCapitalHistory();
          },
        ),
      ],
    );
  }

  // Widget pointsHistoryCell(CapitalHistory pointsHistory, BuildContext context) {
  //   return Padding(
  //     padding: 12.padBottom,
  //     child: Container(
  //       decoration: BoxDecoration(
  //         border: Border.all(color: Colors.grey[300]!),
  //         borderRadius: BorderRadius.circular(20.0),
  //         color: const Color(0xffFBFCFD),
  //       ),
  //       child: ExpansionTile(
  //         expandedCrossAxisAlignment: CrossAxisAlignment.start,
  //         expandedAlignment: Alignment.centerLeft,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20.0),
  //         ),
  //         collapsedShape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20.0),
  //         ),
  //         backgroundColor: const Color(0xffFBFCFD),
  //         collapsedBackgroundColor: const Color(0xffFBFCFD),
  //         title: Text(
  //           pointsHistory.capitalAction ?? '--',
  //           style: context.style20W600.copyWith(
  //             fontSize: Utils.getResponsiveFontSize(
  //               context,
  //               maxFontSize: 22,
  //               minFontSize: 16,
  //             ),
  //           ),
  //         ),
  //         subtitle: Text(
  //           Utils.formateDateTimeStamp(pointsHistory.transactionDate!),
  //           style: context.style16W400.copyWith(
  //             color: AppColors.secondaryColor,
  //           ),
  //         ),
  //         iconColor: AppColors.primaryColor,
  //         collapsedIconColor: AppColors.primaryColor,
  //         leading: headingIcon('ranking'),
  //         childrenPadding: 16.padX,
  //         children: [
  //           divider(),
  //           12.spaceY,
  //           detailRow(
  //             context,
  //             'Debit',
  //             Utils.parseAmount(pointsHistory.debitAmount ?? '0'),
  //           ),
  //           8.spaceY,
  //           detailRow(
  //             context,
  //             'Credit',
  //             Utils.parseAmount(pointsHistory.creditAmount ?? '0'),
  //           ),
  //           8.spaceY,
  //           divider(),
  //           8.spaceY,
  //           balanceRow(
  //             context,
  //             'move-1',
  //             'Balance',
  //             Utils.parseAmount(pointsHistory.closingBalance ?? '0'),
  //           ),
  //           12.spaceY,
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget capitalHistoryCell(
    CapitalHistory capitalHistory,
    BuildContext context,
  ) {
    return Container(
      margin: 12.padBottom,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        margin: 1.padAll,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(20.0),
          color: const Color(0xffFBFCFD),
        ),
        child: Column(
          children: [
            Row(
              children: [
                headingIcon(
                  headingIconPath(capitalHistory.capitalAction ?? ''),
                ),
                12.spaceX,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        capitalHistory.capitalAction ?? '--',
                        style: context.style20W600.copyWith(
                          color: AppColors.primaryColor,
                          fontSize: Utils.getResponsiveFontSize(
                            context,
                            maxFontSize: 20,
                            minFontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  Utils.formateDateTimeStamp(capitalHistory.transactionDate!),
                  style: context.style14W400.copyWith(color: Colors.grey[500]),
                ),
              ],
            ),
            8.spaceY,
            detailRow(
              context,
              capitalHistory.transactionType ?? '',
              Utils.parseAmount(
                capitalHistory.transactionType == 'Credit'
                    ? (capitalHistory.creditAmount ?? '0')
                    : (capitalHistory.debitAmount ?? '0'),
              ),
            ),
            8.spaceY,

            Utils.gradientDivider(),
            8.spaceY,
            balanceRow(
              context,
              'move-1',
              'Balance',
              Utils.parseAmount(capitalHistory.closingBalance ?? '0'),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(BuildContext context, String title, String value) {
    return Row(
      children: [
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
        statusHolder(context, value, title == 'Credit'),
      ],
    );
  }

  String headingIconPath(String title) {
    switch (title) {
      case 'Capital':
        return 'capital_new';
      case 'Withdraw':
        return 'withdraw_new';
      case 'Add Amount':
        return 'add_amount_new';
      case 'Rollover':
        return 'rollover_new';
      case 'F&F':
        return 'FNF_new';
      default:
        return 'total_received';
    }
  }

  Widget statusHolder(BuildContext context, String value, bool isCredit) {
    return Container(
      decoration: BoxDecoration(
        color: isCredit ? const Color(0xffD9FFE2) : const Color(0xffFFE9E5),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Text(
        value,
        style: context.style14W600.copyWith(
          color: isCredit ? const Color(0xff00B22A) : const Color(0xffF2694C),
        ),
      ),
    );
  }

  Widget divider() {
    return const Divider(color: Color(0xffDDE8F0), height: 2);
  }

  Widget balanceRow(
    BuildContext context,
    String icon,
    String title,
    String value,
  ) {
    return Row(
      children: [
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
              maxFontSize: 18,
              minFontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget headingIcon(String icon, {double? size = 16}) {
    return Card(
      shape: const CircleBorder(),
      elevation: 2,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: 6.padAll,
        child: SvgPicture.asset(
          'assets/home/history/$icon.svg',
          height: size,
          width: size,
        ),
      ),
    );
  }
}
