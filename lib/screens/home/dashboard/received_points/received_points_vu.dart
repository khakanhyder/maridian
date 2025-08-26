import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/constants/app_colors.dart';
import 'package:meridian/screens/home/dashboard/received_points/received_points_vm.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';
import 'package:meridian/widgets/filter/filters.dart';
import 'package:meridian/widgets/loading.dart';

class ReceivedPointsScreen extends StackedView<ReceivedPointsViewModel> {
  const ReceivedPointsScreen({
    super.key,
    required this.joiningDate,
    this.userId,
    this.isSubManager = false,
  });
  final String joiningDate;
  final String? userId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    ReceivedPointsViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Received Payments',
      formChild: Card(
        elevation: 0,
        child: SingleChildScrollView(
          child: Padding(
            padding: 16.padAll,
            child: Column(
              children: [
                FilterBar(
                  onGetFilter: (v) {
                    viewModel.fetchReceivedPoints(duration: v);
                    debugPrint('==============++$v++++++++++++++');
                  },
                  filters: ['All', '1 Year', '2 Year'],
                ),
                // TimeFilterSelector(
                //   onSelectionChanged: (v) {
                //     viewModel.fetchReceivedPoints(duration: v);
                //     debugPrint('==============++$v++++++++++++++');
                //   },
                // ),
                28.spaceY,
                if (viewModel.isBusy) ...[const LoadingWidget(), 28.spaceY],
                GlowingInfoCard(
                  heading: 'Total Received',
                  value: viewModel.receivedPoints.totalReceived ?? '0',
                ),
                16.spaceY,
                GlowingInfoCard(
                  heading: 'Withdraw Capital',
                  value: viewModel.receivedPoints.withdrawCapital ?? '0',
                ),
                16.spaceY,
                GlowingInfoCard(
                  heading: 'Transfer',
                  value: viewModel.receivedPoints.transfer ?? '0',
                ),
                16.spaceY,
                GlowingInfoCard(
                  heading: 'Rollover',
                  value: viewModel.receivedPoints.rollover ?? '0',
                ),
                16.spaceY,
                GlowingInfoCard(
                  heading: 'F & F',
                  value: viewModel.receivedPoints.fAndF ?? '0',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  ReceivedPointsViewModel viewModelBuilder(BuildContext context) {
    return ReceivedPointsViewModel(context, userId, isSubManager);
  }
}

class GlowingInfoCard extends StatelessWidget {
  final String heading;
  final String value;

  const GlowingInfoCard({
    super.key,
    required this.heading,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSize = Utils.getResponsiveFontSize(
      context,
      maxFontSize: 24,
      minFontSize: 20,
    );

    return Container(
      padding: 1.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFFBFCFD),
          border: Border.all(color: Colors.white, width: 1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                headingIcon(headingIconPath(heading)),
                8.spaceX,
                Expanded(
                  child: Text(
                    heading,
                    style: context.style24W500.copyWith(
                      fontSize: fontSize,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 32, color: Color(0xffDDE8F0)),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                Utils.parseAmount(value),
                style: context.style20W900.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 28,
                    minFontSize: 20,
                  ),

                  // color: AppColors.secondaryColor,
                ),
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   children: [
            //     // SvgPicture.asset(
            //     //   'assets/home/points-icon.svg',
            //     //   // color: AppColors.secondaryColor,
            //     //   color: Colors.black,
            //     // ),

            //   ],
            // )
          ],
        ),
      ),
    );
  }

  Widget headingIcon(String iconName, {double size = 24}) {
    return SvgPicture.asset(
      'assets/home/history/$iconName.svg',
      color: AppColors.secondaryColor,
      height: size,
      width: size,
    );
  }

  String headingIconPath(String title) {
    switch (title) {
      case 'Total Received':
        return 'total_received';
      case 'Transfer':
        return 'MoveT';
      case 'Withdraw Capital':
        return 'output_points';
      case 'Rollover':
        return 'circulate-1';
      case 'F & F':
        return 'F n F';
      default:
        return 'circulate-1';
    }
  }
}
