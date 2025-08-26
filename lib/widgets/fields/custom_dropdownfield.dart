import 'package:meridian/utils/imports.dart';
import 'package:dropdown_search/dropdown_search.dart';

class CustomDropdownField<T> extends StatefulWidget {
  final String label;
  final List<T> items;
  final T? selectedValue;
  final void Function(T?) onChanged;
  final String? Function(T?)? validator;
  final bool mandatory;

  final String Function(T) itemLabel;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    required this.itemLabel,
    this.selectedValue,
    this.validator,
    this.mandatory = true,
  });

  @override
  CustomDropdownFieldState<T> createState() => CustomDropdownFieldState<T>();
}

class CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
  late T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: widget.label,
            style: context.style18W400,
            children: [
              if (widget.mandatory)
                TextSpan(
                  text: ' *',
                  style: context.style18W400.copyWith(color: Colors.red[600]),
                ),
            ],
          ),
        ),
        8.spaceY,
        DropdownButtonFormField<T>(
          value: _selectedValue,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
          ),
          validator:
              widget.validator ??
              (value) {
                if (widget.mandatory && value == null) {
                  return '${widget.label} is required';
                }
                return null;
              },
          items: widget.items.map((item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                widget.itemLabel(item),
                // T == ProductType || T == ProductStatus
                //     ? item.toString().split('.').last.toCapitalized
                //     : item.toString(),
                style: context.style18W400,
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedValue = value;
            });
            widget.onChanged(value);
          },
        ),
      ],
    );
  }
}

class CustomDropdownFieldF<T> extends StatefulWidget {
  final String label;
  final List<T> items;
  final T? selectedValue;
  final void Function(T?) onChanged;
  final String? Function(T?)? validator;
  final bool mandatory;

  final String Function(T) itemLabel;

  const CustomDropdownFieldF({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    required this.itemLabel,
    this.selectedValue,
    this.validator,
    this.mandatory = true,
  });

  @override
  CustomDropdownFieldFState<T> createState() => CustomDropdownFieldFState<T>();
}

class CustomDropdownFieldFState<T> extends State<CustomDropdownFieldF<T>> {
  late T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label.isNotEmpty) ...[
          Padding(
            padding: 20.padLeft,
            child: Text(
              widget.label,
              style: context.style16W400.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ),
          8.spaceY,
        ],
        DropdownSearch<T>(
          decoratorProps: DropDownDecoratorProps(
            baseStyle: context.style16W600,
            decoration: InputDecoration(
              // labelText: widget.label,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          selectedItem: _selectedValue,
          items: (v, vf) {
            return widget.items;
          },
          compareFn: (item1, item2) => item1 == item2,
          itemAsString: widget.itemLabel,
          onChanged: (value) {
            setState(() {
              _selectedValue = value;
            });
            widget.onChanged(value);
          },
          validator:
              widget.validator ??
              (value) {
                if (widget.mandatory && (value == null)) {
                  return '${widget.label} is required';
                }
                return null;
              },
          popupProps: PopupProps.menu(
            showSearchBox: true,
            showSelectedItems: true,
            searchDelay: const Duration(milliseconds: 0),
            menuProps: MenuProps(
              popUpAnimationStyle: AnimationStyle(
                curve: Curves.bounceIn,
                duration: const Duration(milliseconds: 600),
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            searchFieldProps: TextFieldProps(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: context.style18W400,
              cursorColor: AppColors.primaryColor,
            ),
            constraints: const BoxConstraints(minHeight: 200, maxHeight: 400),
            fit: FlexFit.tight,
          ),
        ),
      ],
    );
  }
}

Future<void> showPaginatedDropdown<T>({
  required BuildContext context,
  required List<T> items,
  required Future<void> Function() onLoadMore,
  required bool isLoading,
  required void Function(T selected) onSelect,
  required String Function(T) itemLabel,
}) async {
  final ScrollController controller = ScrollController();

  controller.addListener(() {
    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 100) {
      if (!isLoading) {
        onLoadMore();
      }
    }
  });

  await showModalBottomSheet(
    context: context,
    builder: (_) {
      return const Text('data');
    },
  );
}
