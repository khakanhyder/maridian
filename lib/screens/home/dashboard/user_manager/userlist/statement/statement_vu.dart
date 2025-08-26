import 'package:meridian/screens/home/dashboard/user_manager/userlist/statement/statement_vm.dart';
import 'package:meridian/utils/imports.dart';

class StatementScreen extends StackedView<StatementViewModel> {
  const StatementScreen({
    super.key,
    required this.title,
    required this.endPoint,
    this.subManagerId,
  });
  final String title;
  final String endPoint;
  final String? subManagerId;

  @override
  Widget builder(
    BuildContext context,
    StatementViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: title,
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
                      title: 'Amount',
                      icon: 'assets/home/points-icon.svg',
                    ),
                  ],
                ),
              ),
              8.spaceY,
              Utils.gradientDivider(),
              28.spaceY,
              viewModel.isBusy
                  ? const LoadingWidget()
                  : Expanded(
                      child: ListView.builder(
                        padding: 0.padAll,
                        itemCount: viewModel.etries.length,
                        itemBuilder: (context, index) {
                          bool isUp = true;
                          if (index > 0) {
                            num lastEntryAmount = num.parse(
                              viewModel.etries[index - 1].amount ?? '0',
                            );
                            num entryAmount = num.parse(
                              viewModel.etries[index].amount ?? '0',
                            );
                            if (lastEntryAmount >= entryAmount) {
                              isUp = false;
                            } else {
                              isUp = true;
                            }
                          }

                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        viewModel.etries[index].month ?? '--',
                                        style: context.style16W600,
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      isUp
                                          ? 'assets/home/arrow-up.svg'
                                          : 'assets/home/arrow-down.svg',
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          Utils.parseAmount(
                                            viewModel.etries[index].amount ??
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
  StatementViewModel viewModelBuilder(BuildContext context) {
    return StatementViewModel(context, endPoint, subManagerId);
  }

  Widget heading(
    BuildContext context, {
    String title = 'Monthly',
    String? icon,
  }) {
    return Text(
      title,
      style: context.style20W500.copyWith(color: AppColors.primaryColor),
    );
  }

  Widget divider({Color? clr}) {
    return Divider(thickness: 1.5, color: clr ?? const Color(0xffDFDFDF));
  }
}
