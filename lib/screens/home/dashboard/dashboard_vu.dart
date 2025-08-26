import 'package:meridian/utils/imports.dart';

import 'package:meridian/widgets/graph/graph.dart';

class DashboardScreen extends StackedView<DashboardViewModel> {
  const DashboardScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: Container(
        height: context.kHeight,
        decoration: BoxDecoration(color: Color(0xff052138)),
        child: Column(
          children: [
            (MediaQuery.of(context).padding.top + 12).spaceY,
            personalDetailsHeader(viewModel, context),
            viewModel.isBusy ? LinearProgressIndicator() : 8.spaceY,
            capitalCard(context, viewModel),
            12.spaceY,
            Expanded(
              child: RefreshIndicator(
                color: AppColors.buttonBGColor,
                onRefresh: () => viewModel.onGetCustomerDashoard(context),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 100.0, end: 0.0),
                  duration: const Duration(milliseconds: 1500),
                  curve: Curves.easeInOutCubic,
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, value),
                      child: child,
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF0F4FC),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(36),
                        topRight: Radius.circular(36),
                      ),
                    ),
                    child: Column(
                      children: [
                        20.spaceY,
                        Padding(
                          padding: 20.padX,
                          child: Row(
                            children: [
                              action(
                                context,
                                'Transfer / Rollover',
                                'tr',
                                isHighlighted:
                                    viewModel.customerDashboard.isClosing ??
                                    false,
                                onTap:
                                    (viewModel
                                                .customerDashboard
                                                .isClosingRequested ??
                                            false) &&
                                        viewModel.customerDashboard.isClosing!
                                    ? () => showGenAlert(
                                        context,
                                        'You have already created Request for this Closing',
                                      )
                                    : (viewModel.customerDashboard.isClosing ??
                                          false)
                                    ? () {
                                        num closingPoints =
                                            Utils.parseAmountinNum(
                                              viewModel
                                                      .customerDashboard
                                                      .closingPayment ??
                                                  '0',
                                            );

                                        showCustomSheet(
                                          context,
                                          icon: 'tr',
                                          title: 'Transfer / Rollover',
                                          iconGradient: viewModel.trColors,
                                          points: Utils.parseAmountinNum(
                                            viewModel
                                                    .customerDashboard
                                                    .closingPayment ??
                                                '0',
                                          ),
                                          children: [
                                            ClosingAppTextField(
                                              controller: viewModel
                                                  .transferPointsController,
                                              label: 'Transfer',
                                              onSaved: (v) {
                                                final input = v?.replaceAll(
                                                  ',',
                                                  '',
                                                );
                                                viewModel.transferPoints =
                                                    num.tryParse(input!) ?? 0;
                                                final difference =
                                                    closingPoints -
                                                    viewModel.transferPoints;

                                                if (difference <= 0) {
                                                  viewModel
                                                      .transferPointsController
                                                      .text = closingPoints
                                                      .toAmount;
                                                  viewModel
                                                          .transferPointsController
                                                          .selection =
                                                      TextSelection.fromPosition(
                                                        TextPosition(
                                                          offset: viewModel
                                                              .transferPointsController
                                                              .text
                                                              .length,
                                                        ),
                                                      );

                                                  viewModel
                                                          .rolloverPointsController
                                                          .text =
                                                      '0';
                                                  viewModel.transferPoints =
                                                      closingPoints;
                                                  viewModel.rolloverPoints = 0;
                                                } else {
                                                  viewModel
                                                      .rolloverPointsController
                                                      .text = difference
                                                      .toAmount;
                                                  viewModel.rolloverPoints =
                                                      difference;
                                                }
                                              },
                                            ),
                                            20.spaceY,
                                            ClosingAppTextField(
                                              controller: viewModel
                                                  .rolloverPointsController,
                                              label: 'Rollover',
                                              onSaved: (v) {
                                                viewModel.rolloverPoints =
                                                    num.parse(
                                                      (v ?? '0').replaceAll(
                                                        ',',
                                                        '',
                                                      ),
                                                    );
                                                num difference =
                                                    closingPoints -
                                                    viewModel.rolloverPoints;

                                                if (difference <= 0) {
                                                  viewModel
                                                      .rolloverPointsController
                                                      .text = closingPoints
                                                      .toAmount;
                                                  viewModel
                                                          .transferPointsController
                                                          .text =
                                                      '0';
                                                  viewModel.rolloverPoints =
                                                      closingPoints;
                                                  viewModel.transferPoints = 0;
                                                } else {
                                                  viewModel
                                                      .transferPointsController
                                                      .text = difference
                                                      .toAmount;
                                                  viewModel.transferPoints =
                                                      difference;
                                                }
                                              },
                                            ),
                                          ],
                                          onSubmit: (stopLoading) {
                                            viewModel.onClosingMoveCirculate(
                                              context,
                                              stopLoading,
                                              closingPoint:
                                                  Utils.parseAmountinNum(
                                                    viewModel
                                                            .customerDashboard
                                                            .closingPayment ??
                                                        '0',
                                                  ),
                                              type: 'Transfer - Rollover',
                                            );
                                          },
                                        ).then((v) {
                                          viewModel.transferPointsController
                                              .clear();
                                          viewModel.rolloverPointsController
                                              .clear();
                                          viewModel.outputPointsController
                                              .clear();
                                          viewModel.transferPoints = 0;
                                          viewModel.rolloverPoints = 0;
                                          viewModel.outputPoints = 0;
                                        });
                                      }
                                    : () => showAlert(
                                        context,
                                        'Transfer / Rollover',
                                      ),
                              ),
                              12.spaceX,
                              action(
                                context,
                                'Direct Rollover',
                                'dr',

                                onTap:
                                    (viewModel
                                                .customerDashboard
                                                .isClosingRequested ??
                                            false) &&
                                        viewModel.customerDashboard.isClosing!
                                    ? () => showGenAlert(
                                        context,
                                        'You have already created Request for this Closing',
                                      )
                                    : (viewModel.customerDashboard.isClosing ??
                                          false)
                                    ? () {
                                        viewModel.rolloverPoints =
                                            Utils.parseAmountinNum(
                                              viewModel
                                                      .customerDashboard
                                                      .closingPayment ??
                                                  '0',
                                            );

                                        viewModel
                                                .rolloverPointsController
                                                .text =
                                            viewModel.rolloverPoints.toAmount;

                                        showCustomSheet(
                                          context,
                                          icon: 'dr',
                                          title: 'Direct Rollover',
                                          iconGradient: viewModel.drColors,
                                          points: Utils.parseAmountinNum(
                                            viewModel
                                                    .customerDashboard
                                                    .closingPayment ??
                                                '0',
                                          ),
                                          children: [
                                            ClosingAppTextField(
                                              controller: viewModel
                                                  .rolloverPointsController,
                                              readOnly: true,
                                              label: 'Rollover',
                                              onSaved: (v) {},
                                            ),
                                          ],
                                          onSubmit: (stopLoading) {
                                            viewModel.onClosingMoveCirculate(
                                              context,
                                              stopLoading,
                                              closingPoint:
                                                  Utils.parseAmountinNum(
                                                    viewModel
                                                            .customerDashboard
                                                            .closingPayment ??
                                                        '0',
                                                  ),
                                              type: 'Rollover',
                                            );
                                          },
                                        ).then((v) {
                                          viewModel.transferPointsController
                                              .clear();
                                          viewModel.rolloverPointsController
                                              .clear();
                                          viewModel.outputPointsController
                                              .clear();
                                          viewModel.transferPoints = 0;
                                          viewModel.rolloverPoints = 0;
                                          viewModel.outputPoints = 0;
                                        });
                                      }
                                    : () =>
                                          showAlert(context, 'Direct Rollover'),
                              ),
                            ],
                          ),
                        ),

                        20.spaceY,
                        Expanded(child: graph(viewModel)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget graph(DashboardViewModel viewModel) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffFFFEFE),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SfColumnChart(
        title: 'Closing Analytics',
        xAxisTitle: 'Closing tenure',
        yAxisTitle: 'Closing Payment',
        data: viewModel.sample,
        data2: viewModel.sample2,
        data3: viewModel.sample3,

        onPointTap: (d) {
          // Example: print tapped value
          final sp = viewModel.sample[d.pointIndex!];
          debugPrint('Tapped: ${sp.category} = ${sp.value}');
        },
      ),
    );
  }

  Widget capitalCard(BuildContext context, DashboardViewModel viewModel) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: 0.0),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        final double angle = value * 3.1416 / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          child: child,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        margin: 16.padAll,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            image: AssetImage('assets/home/card-bg.png'),
          ),

          borderRadius: BorderRadius.circular(40),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => AppRouter.push(context, ProfileScreen()),
                    child: Row(
                      children: [
                        if (viewModel
                                .customerDashboard
                                .profileImageCompleteUrl !=
                            null) ...[
                          ImageWidget(
                            size: 40,
                            url: viewModel
                                .customerDashboard
                                .profileImageCompleteUrl,
                          ),
                          20.spaceX,
                        ],
                        Expanded(
                          child: Text(
                            (viewModel.customerDashboard.name ?? '--')
                                .toTitleCase,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.style20W400.copyWith(
                              color: Colors.white,
                              fontSize: Utils.getResponsiveFontSize(
                                context,
                                maxFontSize: 20,
                                minFontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => AppRouter.push(context, CapitalHistoryScreen()),
                  child: Padding(
                    padding: 12.padLeft,
                    child: SvgPicture.asset(
                      'assets/home/export.svg',
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ],
            ),
            24.spaceY,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  'assets/home/capital-icon.svg',
                  fit: BoxFit.scaleDown,
                ),
                20.spaceX,
                Text(
                  'Capital',
                  style: context.style24W400.copyWith(
                    color: Colors.white,
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 20,
                      minFontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            8.spaceY,
            capitalBalanceRow(viewModel, context),
            24.spaceY,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'ACD  ${Utils.formateDateTimeStamp(viewModel.customerDashboard.enrollmentDate ?? 0)}',
                  style: context.style14W400.copyWith(
                    color: Colors.white,
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 12,
                      minFontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget capitalBalanceRow(DashboardViewModel viewModel, BuildContext context) {
    return InkWell(
      onTap: viewModel.toggleShowBalance,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.0, 0.3),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Text(
              viewModel.showBalance
                  ? Utils.parseAmount(
                      viewModel.customerDashboard.capital ?? '0',
                    )
                  : '*******',
              key: ValueKey(viewModel.showBalance),
              style: context.style12W600.copyWith(
                color: Colors.white,
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 32,
                  minFontSize: 28,
                ),
              ),
            ),
          ),
          12.spaceX,
          SvgPicture.asset(
            viewModel.showBalance
                ? 'assets/auth/visible.svg'
                : 'assets/auth/visible-off.svg',
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget action(
    BuildContext context,
    String title,
    String icon, {
    // List<Color>? gradientColors,
    bool isHighlighted = false,
    void Function()? onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: 8.padAll,
          decoration: BoxDecoration(
            color: isHighlighted ? Color(0xffFF851B) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xffDAEBFF)),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 4),
                blurRadius: 13.1,
                color: Color(0xffE8E8F4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    padding: 8.padAll,
                    decoration: BoxDecoration(
                      color: isHighlighted ? Colors.white : Color(0xff00B4D7),
                      borderRadius: BorderRadius.circular(10),
                      // gradient: LinearGradient(
                      //   begin: Alignment.topCenter,
                      //   end: Alignment.bottomCenter,
                      //   colors:
                      //       gradientColors ??
                      //       [Color(0xff0088FF), Color(0xff052138)],
                      // ),
                    ),
                    child: SvgPicture.asset(
                      'assets/home/$icon.svg',
                      fit: BoxFit.scaleDown,
                      color: isHighlighted ? Color(0xffFF851B) : Colors.white,
                    ),
                  ),
                  12.spaceX,
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 2,
                      style: context.style20W600.copyWith(
                        color: isHighlighted ? Colors.white : Colors.black,
                        fontSize: Utils.getResponsiveFontSize(
                          context,
                          maxFontSize: 14,
                          minFontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  // if (isHighlighted) BlinkingRedDot(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding personalDetailsHeader(
    DashboardViewModel viewModel,
    BuildContext context,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          24.spaceX,
          SvgPicture.asset(
            'assets/home/Meridian-home.svg',
            fit: BoxFit.scaleDown,
          ),
          Spacer(),
          SvgPicture.asset(
            'assets/home/notification-icon.svg',
            fit: BoxFit.scaleDown,
          ),
        ],
      ),
    );
  }

  @override
  DashboardViewModel viewModelBuilder(BuildContext context) {
    return DashboardViewModel(context);
  }
}
