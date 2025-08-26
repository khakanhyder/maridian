import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/screens/home/dashboard/auto_circulate/confirmation/confirmation_vm.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';
import 'package:meridian/widgets/buttons/buttons.dart';

class ConfirmationScreen extends StackedView<ConfirmationViewModel> {
  const ConfirmationScreen({
    super.key,
    required this.title,
    required this.value,
    required this.userId,
  });
  final String title;
  final String value;
  final String userId;

  @override
  Widget builder(
    BuildContext context,
    ConfirmationViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Confirmation',
      formChild: Card(
        elevation: 0,
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              20.spaceY,
              headingCard(context),
              20.spaceY,
              Container(
                margin: 12.padAll,
                padding: 1.padAll,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xff099BEE), Color(0xff7AA9EE)],
                  ),
                ),
                child: Container(
                  padding: 20.padX,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF0EF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      40.spaceY,
                      Text(
                        'NOTE: This request will be processed immediately & irreversible.',
                        style: context.style16W600.copyWith(
                          color: Colors.red[600],
                          fontSize: context.kWidth <= 290
                              ? 12
                              : context.kWidth > 290 && context.kWidth < 340
                              ? 14
                              : 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      (context.kWidth <= 290
                              ? 40
                              : context.kWidth > 290 && context.kWidth < 340
                              ? 60
                              : 80)
                          .spaceY,
                      Text(
                        'Are you sure you have selected correct option ?',
                        style: context.style16W600.copyWith(
                          fontSize: context.kWidth <= 290
                              ? 12
                              : context.kWidth > 290 && context.kWidth < 340
                              ? 14
                              : 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      40.spaceY,
                      Row(
                        children: [
                          Expanded(
                            child: AppOutlineButton(
                              height: context.kWidth <= 290 ? 40 : 48,
                              label: 'No',
                              onTap: context.pop,
                            ),
                          ),
                          20.spaceX,
                          Expanded(
                            child: AppLoadingButton(
                              height: context.kWidth <= 290 ? 40 : 48,
                              isLoading: viewModel.isBusy,
                              btnLabel: 'Yes',
                              onTap: () => viewModel.onCreateAutoCirculate(
                                num.parse(title),
                              ),
                            ),
                          ),
                        ],
                      ),
                      40.spaceY,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  ConfirmationViewModel viewModelBuilder(BuildContext context) {
    return ConfirmationViewModel(context);
  }

  Widget headingCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff099BEE), Color(0xff7AA9EE)],
        ),
      ),

      margin: 12.padX,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: context.style24W600.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: context.kWidth <= 290
                    ? 40
                    : context.kWidth > 290 && context.kWidth < 340
                    ? 64
                    : 100,
                minFontSize: context.kWidth <= 290
                    ? 32
                    : context.kWidth > 290 && context.kWidth < 340
                    ? 56
                    : 72,
              ),
              color: Colors.white,
            ),
          ),
          (context.kWidth <= 290
                  ? 16
                  : context.kWidth > 290 && context.kWidth < 340
                  ? 28
                  : 40)
              .spaceX,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Upcoming Closing',
                style: context.style24W600.copyWith(
                  color: Colors.white,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: context.kWidth <= 290
                        ? 16
                        : context.kWidth > 290 && context.kWidth < 340
                        ? 20
                        : 24,
                    minFontSize: context.kWidth <= 290
                        ? 12
                        : context.kWidth > 290 && context.kWidth < 340
                        ? 16
                        : 20,
                  ),
                ),
              ),
              8.spaceY,
              Text(
                'Equivalent $value months',
                style: context.style20W500.copyWith(
                  color: Colors.white,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: context.kWidth <= 290
                        ? 14
                        : context.kWidth > 290 && context.kWidth < 340
                        ? 16
                        : 20,
                    minFontSize: context.kWidth <= 290
                        ? 10
                        : context.kWidth > 290 && context.kWidth < 340
                        ? 12
                        : 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
