import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meridian/widgets/fields/custom_text_field.dart';

class AppSearchField extends StatefulWidget {
  final String label;
  final String svgIconPath;
  final Function(String) onSearch;
  final Duration debounceDuration;

  const AppSearchField({
    super.key,
    required this.label,
    required this.svgIconPath,
    required this.onSearch,
    this.debounceDuration = const Duration(milliseconds: 500),
  });

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  String _lastSearched = '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onSearchChanged);
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(widget.debounceDuration, () {
      final searchText = _controller.text.trim();
      if (searchText != _lastSearched) {
        _lastSearched = searchText;
        widget.onSearch(searchText);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      onSaved: (v) => _controller.text = v ?? '',
      label: widget.label,
      headingLabel: false,
      textInputAction: TextInputAction.done,
      prefixIcon: SvgPicture.asset(widget.svgIconPath, fit: BoxFit.scaleDown),
    );
  }
}
