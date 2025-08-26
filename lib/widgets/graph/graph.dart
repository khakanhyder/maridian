import 'package:meridian/utils/imports.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Data model
class SalesPoint {
  final String category;
  final num value;
  final Color? color;
  SalesPoint(this.category, this.value, {this.color});
}

/// Reusable Column Chart component
class SfColumnChart extends StatelessWidget {
  const SfColumnChart({
    super.key,
    required this.title,
    required this.data,
    required this.data2,
    required this.data3,
    this.yAxisTitle,
    this.xAxisTitle,
    this.showDataLabels = false,
    this.enableTooltip = true,
    this.borderRadius = 0,
    this.trackColor,
    this.onPointTap,
  });

  final String title;
  final List<SalesPoint> data;
  final List<SalesPoint> data2;
  final List<SalesPoint> data3;
  final String? yAxisTitle;
  final String? xAxisTitle;
  final bool showDataLabels;
  final bool enableTooltip;
  final double borderRadius;
  final Color? trackColor;
  final void Function(ChartPointDetails details)? onPointTap;

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      title: ChartTitle(
        text: title,
        textStyle: context.style12W400.copyWith(
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 12,
            minFontSize: 10,
          ),
        ),
      ),
      legend: const Legend(isVisible: false),
      tooltipBehavior: TooltipBehavior(enable: enableTooltip),

      primaryXAxis: CategoryAxis(
        // isVisible: false,
        // arrangeByIndex: true,
        title: AxisTitle(text: ''),
        labelStyle: TextStyle(
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 12,
            minFontSize: 8,
          ),
          color: Colors.black87,
        ),
        majorGridLines: const MajorGridLines(
          width: 0,
          // color: Color(0xffE0E0E0),
        ),
      ),
      primaryYAxis: NumericAxis(
        // isVisible: false,
        labelStyle: TextStyle(
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 12,
            minFontSize: 8,
          ),
          color: Colors.black87,
        ),
        // title: AxisTitle(text: yAxisTitle),
        title: AxisTitle(text: ''),
        // axisLine: const AxisLine(width: 1, color: Color(0xffE0E0E0)),
        majorTickLines: const MajorTickLines(size: 1, color: Color(0xffE0E0E0)),
      ),
      series: <ColumnSeries<SalesPoint, String>>[
        ColumnSeries<SalesPoint, String>(
          dataSource: data,
          xValueMapper: (sp, _) => sp.category,
          yValueMapper: (sp, _) => sp.value,
          pointColorMapper: (sp, _) => sp.color,
          dataLabelSettings: DataLabelSettings(isVisible: showDataLabels),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(borderRadius),
          ),
          onPointTap: onPointTap == null
              ? null
              : (ChartPointDetails details) => onPointTap!(details),

          isTrackVisible: trackColor != null,
          trackColor: trackColor ?? Colors.transparent,

          width: 0.48,
          spacing: 0,
        ),
        ColumnSeries<SalesPoint, String>(
          dataSource: data2,
          xValueMapper: (sp, _) => sp.category,
          yValueMapper: (sp, _) => sp.value,
          pointColorMapper: (sp, _) => sp.color,
          dataLabelSettings: DataLabelSettings(isVisible: showDataLabels),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(borderRadius),
          ),
          onPointTap: onPointTap == null
              ? null
              : (ChartPointDetails details) => onPointTap!(details),
          // Optional: show a faint track behind columns
          isTrackVisible: trackColor != null,
          trackColor: trackColor ?? Colors.transparent,

          width: 0.48,
          spacing: 0,
        ),
        // ColumnSeries<SalesPoint, String>(
        //   dataSource: data3,
        //   xValueMapper: (sp, _) => sp.category,
        //   yValueMapper: (sp, _) => sp.value,
        //   pointColorMapper: (sp, _) => sp.color,
        //   dataLabelSettings: DataLabelSettings(isVisible: showDataLabels),
        //   borderRadius: BorderRadius.vertical(
        //     top: Radius.circular(borderRadius),
        //   ),
        //   onPointTap: onPointTap == null
        //       ? null
        //       : (ChartPointDetails details) => onPointTap!(details),
        //   // Optional: show a faint track behind columns
        //   isTrackVisible: trackColor != null,
        //   trackColor: trackColor ?? Colors.transparent,

        //   width: 0.48,
        //   spacing: 0,
        // ),
      ],
    );
  }
}
