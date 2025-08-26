import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:meridian/constants/app_colors.dart';

class TimeFilterSelector extends StatefulWidget {
  final Function(String selectedValue) onSelectionChanged;

  const TimeFilterSelector({super.key, required this.onSelectionChanged});

  @override
  TimeFilterSelectorState createState() => TimeFilterSelectorState();
}

class TimeFilterSelectorState extends State<TimeFilterSelector> {
  List<bool> isSelected = [true, false, false];
  final List<String> options = ['All', '1 Year', '2 Year'];

  void _updateSelection(int index) {
    setState(() {
      for (int i = 0; i < isSelected.length; i++) {
        isSelected[i] = i == index;
      }
    });

    widget.onSelectionChanged(options[index]);
  }

  @override
  Widget build(BuildContext context) {
    return ToggleButtons(
      constraints: BoxConstraints(
        maxWidth: context.kWidth,
        minWidth: 80,
        minHeight: 36,
      ),
      textStyle: context.style14W600,
      fillColor: AppColors.primaryColor,
      selectedColor: Colors.white,
      borderRadius: BorderRadius.circular(100),
      isSelected: isSelected,
      onPressed: _updateSelection,
      children: options
          .map(
            (option) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(option),
            ),
          )
          .toList(),
    );
  }
}

class FilterBar extends StatefulWidget {
  const FilterBar({
    super.key,
    required this.onGetFilter,
    this.filters = const ['Month', '2 Months', 'All'],
  });
  final void Function(String selected) onGetFilter;
  final List<String> filters;

  @override
  FilterBarState createState() => FilterBarState();
}

class FilterBarState extends State<FilterBar> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    const double containerHeight = 42;
    const BorderRadius borderRadius = BorderRadius.all(Radius.circular(24));

    return Container(
      height: containerHeight,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: borderRadius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: widget.filters.map((filter) {
          final bool isSelected = selectedFilter == filter;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (selectedFilter != filter) {
                  setState(() {
                    selectedFilter = filter;
                    widget.onGetFilter(selectedFilter);
                  });
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: borderRadius,
                  boxShadow: isSelected
                      ? const [
                          BoxShadow(
                            color: Color(0x22000000),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  filter,
                  style: context.style14W600.copyWith(
                    color: isSelected
                        ? AppColors.secondaryColor
                        : const Color(0xFF555555),
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
