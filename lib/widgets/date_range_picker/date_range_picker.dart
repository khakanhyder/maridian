import 'package:meridian/utils/imports.dart';

class SimpleDateRangePicker extends StatefulWidget {
  final Function(int fromTimestamp, int toTimestamp) onDateRangeSelected;

  const SimpleDateRangePicker({super.key, required this.onDateRangeSelected});

  @override
  SimpleDateRangePickerState createState() => SimpleDateRangePickerState();
}

class SimpleDateRangePickerState extends State<SimpleDateRangePicker> {
  DateTimeRange? _selectedRange;

  void clearDateRange() {
    setState(() {
      _selectedRange = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickDateRange,
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          color: const Color(0xffF5F6F6),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.secondaryColor, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _selectedRange == null
                  ? "Select Date Range"
                  : "${Utils.formateDateTimeStamp(_selectedRange!.start.millisecondsSinceEpoch)} → ${Utils.formateDateTimeStamp(_selectedRange!.end.millisecondsSinceEpoch)}",
              style: context.style14W600.copyWith(
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 16,
                  minFontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
      initialDateRange:
          _selectedRange ??
          DateTimeRange(start: now.subtract(const Duration(days: 7)), end: now),
    );

    if (picked != null) {
      setState(() {
        _selectedRange = picked;
      });

      // Convert to UNIX timestamp in seconds
      final fromTimestamp = picked.start.millisecondsSinceEpoch;
      final toTimestamp = picked.end.millisecondsSinceEpoch;

      widget.onDateRangeSelected(fromTimestamp, toTimestamp);
    }
  }
}
