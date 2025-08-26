import 'package:meridian/utils/imports.dart';

class BimonthlyRationScreen extends StackedView<BimonthlyRatioViewModel> {
  const BimonthlyRationScreen({super.key, required this.customerDashboard});
  final CustomerDashboard customerDashboard;

  @override
  Widget builder(
    BuildContext context,
    BimonthlyRatioViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Bimonthly Ratio',
      formChild: Card(
        elevation: 0,
        child: Padding(
          padding: 16.padAll,
          child: Column(
            children: [
              100.spaceY,
              RatioChart(
                percentage: double.parse(customerDashboard.profitRatio ?? '0'),
              ),
              40.spaceY,

              Container(
                padding: 1.padAll,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: AppColors.gradientColors),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  padding: 20.padAll,
                  width: context.kWidth - 80,
                  decoration: BoxDecoration(
                    color: Color(0xffFAFDFF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/home/capital-pt.svg',
                        height: 20,
                        color: AppColors.primaryColor,
                      ),
                      12.spaceY,
                      Text(
                        customerDashboard.businessRatio!.toAmount,
                        style: context.style24W900.copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      8.spaceY,

                      SizedBox(
                        width: 120,
                        child: Divider(
                          color: Colors.grey[300],
                          height: 0,
                          thickness: 2,
                        ),
                      ),
                      28.spaceY,
                      Text(
                        Utils.convertNumberToWords(
                          customerDashboard.businessRatio!,
                        ),
                        style: context.style18W400,
                      ),
                      12.spaceY,
                      Text(
                        Utils.formateDateTimeStamp(
                          customerDashboard.closingDate ?? 0,
                        ),
                      ),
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
  BimonthlyRatioViewModel viewModelBuilder(BuildContext context) {
    return BimonthlyRatioViewModel();
  }
}
