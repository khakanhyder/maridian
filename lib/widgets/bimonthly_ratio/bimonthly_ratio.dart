import 'package:meridian/utils/imports.dart';

class RatioChart extends StatelessWidget {
  final double percentage;

  const RatioChart({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return PieChart(
      centerWidget: Text(
        '${percentage.toStringAsFixed(1)}%',
        style: context.style20W600.copyWith(
          color: AppColors.primaryColor,
          fontSize: 24,
        ),
      ),
      initialAngleInDegree: 270,
      legendOptions: const LegendOptions(showLegends: false),
      chartRadius: 0.4 * MediaQuery.of(context).size.width,
      dataMap: {"BimonthlyRatio": percentage},
      ringStrokeWidth: 16,
      animationDuration: const Duration(milliseconds: 800),
      chartType: ChartType.ring,
      baseChartColor: const Color(0xFFE5F3EF),
      colorList: const [Color(0xFF1BC99F), Color(0xFFE5F3EF)],
      chartValuesOptions: const ChartValuesOptions(
        showChartValues: false,

        // showChartValueBackground: true,
        // showChartValuesInPercentage: true,
        // chartValueBackgroundColor: Colors.transparent,
        // decimalPlaces: 1,
        // chartValueStyle: context.style20W600.copyWith(
        //   color: Colors.black,
        // ),
      ),
      totalValue: 100,
    );
  }
}
