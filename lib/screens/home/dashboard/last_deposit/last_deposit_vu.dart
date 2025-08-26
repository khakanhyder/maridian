import 'package:meridian/screens/home/dashboard/last_deposit/last_deposit_vm.dart';
import 'package:meridian/utils/imports.dart';

class LastDepositScreen extends StackedView<LastDepositViewModel> {
  const LastDepositScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    LastDepositViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Last Deposit',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 12.padAll,
          child: Column(
            children: [
              Padding(
                padding: 24.padX,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    heading(context),
                    heading(
                      context,
                      title: 'Deposit',
                      icon: 'assets/home/points-icon.svg',
                    ),
                  ],
                ),
              ),
              16.spaceY,
              divider(clr: const Color(0xff005C90)),
              20.spaceY,
              viewModel.isBusy
                  ? const LoadingWidget()
                  : Expanded(
                      child: ListView.builder(
                        // shrinkWrap: true,
                        // physics: const NeverScrollableScrollPhysics(),
                        padding: 0.padAll,
                        itemCount: viewModel.etries.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 8,
                                ),
                                child: Row(
                                  // mainAxisAlignment:
                                  //     MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        Utils.formateDateTimeStamp(
                                          viewModel
                                                  .etries[index]
                                                  .transactionDate ??
                                              0,
                                        ),
                                        style: context.style16W600,
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      'assets/home/add_rounded.svg',
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          Utils.parseAmount(
                                            viewModel
                                                    .etries[index]
                                                    .creditAmount ??
                                                '0',
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: context.style18W600.copyWith(
                                            color: Colors.green[600],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              divider(),
                            ],
                          );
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
  LastDepositViewModel viewModelBuilder(BuildContext context) {
    return LastDepositViewModel(context);
  }

  Widget heading(BuildContext context, {String title = 'Date', String? icon}) {
    return Text(title, style: context.style20W600);
  }

  Widget divider({Color? clr}) {
    return Divider(thickness: 1.5, color: clr ?? const Color(0xffDFDFDF));
  }
}
