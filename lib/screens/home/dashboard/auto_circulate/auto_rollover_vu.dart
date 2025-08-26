import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/constants/app_colors.dart';
import 'package:meridian/screens/home/dashboard/auto_circulate/auto_rollover_vm.dart';
import 'package:meridian/screens/home/dashboard/auto_circulate/confirmation/confirmation_vu.dart';
import 'package:meridian/utils/app_router.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';

class AutoRolloverScreen extends StackedView<AutoRolloverViewModel> {
  const AutoRolloverScreen({super.key, required this.userId});
  final String userId;

  @override
  Widget builder(
    BuildContext context,
    AutoRolloverViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Auto Rollover',
      formChild: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xff099BEE), Color(0xff7AA9EE)],
                  ),
                ),
                margin: 0.padAll,
                padding: 16.padAll,
                child: Column(
                  children: [
                    12.spaceY,
                    Text(
                      'As per your selected option, the system will auto Rollover your Closing Payment.',
                      style: context.style16W600.copyWith(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    20.spaceY,
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        child: Text(
                          'Note: System will lock your request as per selected term.',
                          style: context.style16W500.copyWith(
                            color: Colors.red[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              28.spaceY,
              Row(
                children: [
                  Expanded(
                    child: GlowingInfoCard(
                      title: '2',
                      heading: 'Upcoming Closing',
                      value: 'Equivalent 4 months',
                      onTap: () => AppRouter.push(
                        context,
                        ConfirmationScreen(
                          title: '2',
                          value: '4',
                          userId: userId,
                        ),
                      ),
                    ),
                  ),
                  16.spaceX,
                  Expanded(
                    child: GlowingInfoCard(
                      title: '3',
                      heading: 'Upcoming Closing',
                      value: 'Equivalent 6 months',
                      onTap: () => AppRouter.push(
                        context,
                        ConfirmationScreen(
                          title: '3',
                          value: '6',
                          userId: userId,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              16.spaceY,
              Row(
                children: [
                  Expanded(
                    child: GlowingInfoCard(
                      title: '4',
                      heading: 'Upcoming Closing',
                      value: 'Equivalent 8 months',
                      onTap: () => AppRouter.push(
                        context,
                        ConfirmationScreen(
                          title: '4',
                          value: '8',
                          userId: userId,
                        ),
                      ),
                    ),
                  ),
                  16.spaceX,
                  Expanded(
                    child: GlowingInfoCard(
                      title: '5',
                      heading: 'Upcoming Closing',
                      value: 'Equivalent 10 months',
                      onTap: () => AppRouter.push(
                        context,
                        ConfirmationScreen(
                          title: '5',
                          value: '10',
                          userId: userId,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // 28.spaceY,
            ],
          ),
        ),
      ),
    );
  }

  @override
  AutoRolloverViewModel viewModelBuilder(BuildContext context) {
    return AutoRolloverViewModel();
  }
}

class GlowingInfoCard extends StatelessWidget {
  final String heading;
  final String value;
  final String title;
  final void Function()? onTap;

  const GlowingInfoCard({
    super.key,
    required this.heading,
    required this.value,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 1.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.gradientColors),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff099bee).withOpacity(0.1),
                blurRadius: 1,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.spaceY,
              Text(
                title,
                style: context.style24W900.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 84,
                    minFontSize: 32,
                  ),
                ),
              ),
              // 8.spaceY,
              Text(
                heading,
                style: context.style20W600.copyWith(
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 16,
                    minFontSize: 14,
                  ),
                ),
              ),
              4.spaceY,
              Text(
                value,
                style: context.style20W600.copyWith(
                  color: AppColors.secondaryColor,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 12,
                    minFontSize: 10,
                  ),
                ),
              ),
              12.spaceY,
            ],
          ),
        ),
      ),
    );
  }

  Widget headingIcon(String icon, {double? size = 32}) {
    return Card(
      shape: const CircleBorder(),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: SvgPicture.asset(
        'assets/home/history/$icon.svg',
        // color: AppColors.secondaryColor,
        height: size,
        width: size,
      ),
    );
  }
}
