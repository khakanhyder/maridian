import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';

import 'package:meridian/services/input_formatter.dart';
import 'package:meridian/utils/utils.dart';

import '../../constants/app_colors.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final bool headingLabel;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FormFieldSetter<String> onSaved;
  final FormFieldSetter<String>? onChanged;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final bool mandatory;
  final List<TextInputFormatter>? inputFormatters;
  final String initialValue;
  final bool readOnly;
  final Iterable<String>? autofillHints;

  const AppTextField({
    super.key,
    required this.label,
    this.headingLabel = true,
    this.suffixIcon,
    this.prefixIcon,
    required this.onSaved,
    this.onChanged,
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.validator,
    this.mandatory = true,
    this.inputFormatters,
    this.initialValue = '',
    this.readOnly = false,
    this.autofillHints,
  });

  @override
  AppTextFieldState createState() => AppTextFieldState();
}

class AppTextFieldState extends State<AppTextField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.headingLabel) ...[
          Padding(
            padding: 20.padLeft,
            child: Text(
              widget.mandatory ? '${widget.label} *' : widget.label,
              style: context.style16W400.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ),
          8.spaceY,
        ],

        TextFormField(
          readOnly: widget.readOnly,
          initialValue: widget.initialValue,
          autofillHints: widget.autofillHints,
          focusNode: _focusNode,
          onChanged: widget.onChanged ?? widget.onSaved,
          onSaved: widget.onSaved,
          style: context.style16W600.copyWith(
            fontSize: context.kWidth < 290 ? 14 : 16,
          ),

          inputFormatters: widget.inputFormatters,
          decoration: InputDecoration(
            floatingLabelStyle: context.style20W400.copyWith(
              color: AppColors.blackColor,
            ),
            errorMaxLines: 2,

            errorStyle: context.style14W400.copyWith(color: Colors.red[600]),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 16,
            ),
            suffixIcon: widget.suffixIcon,
            prefixIcon: widget.prefixIcon,
            // labelText: !widget.headingLabel ? widget.label : null,
            labelText: widget.headingLabel
                ? null
                : widget.mandatory
                ? '${widget.label} *'
                : widget.label,
            labelStyle: context.style16W400.copyWith(
              color: AppColors.blackColor,
              fontSize: context.kWidth < 290 ? 14 : 16,
            ),
          ),
          cursorColor: AppColors.primaryColor,
          textInputAction: widget.textInputAction,
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          validator: widget.mandatory
              ? widget.validator ??
                    (value) {
                      if (value == null || value.trim().isEmpty) {
                        return '${widget.label} is required';
                      }
                      return null;
                    }
              : null,
        ),
      ],
    );
  }
}

class ClosingAppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String label;

  final Widget? suffixIcon;
  final FormFieldSetter<String> onSaved;
  final TextInputAction textInputAction;

  final bool mandatory;

  final bool readOnly;

  const ClosingAppTextField({
    super.key,
    required this.label,
    this.controller,

    this.suffixIcon,
    required this.onSaved,
    this.textInputAction = TextInputAction.done,

    this.mandatory = true,

    this.readOnly = false,
  });

  @override
  ClosingAppTextFieldState createState() => ClosingAppTextFieldState();
}

class ClosingAppTextFieldState extends State<ClosingAppTextField> {
  CommaTextInputFormatter commaSeparator = CommaTextInputFormatter();

  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      readOnly: widget.readOnly,
      focusNode: _focusNode,
      onChanged: widget.onSaved,
      onSaved: widget.onSaved,

      textAlign: TextAlign.center,
      style: context.style20W600.copyWith(
        color: AppColors.primaryColor,
        fontSize: Utils.getResponsiveFontSize(
          context,
          maxFontSize: context.kWidth < 290 ? 28 : 36,
          minFontSize: context.kWidth < 290 ? 20 : 32,
        ),
      ),
      inputFormatters: [commaSeparator],

      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 36,
          vertical: 16,
        ),
        suffixIcon: widget.suffixIcon,

        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            8.spaceX,
            Text(
              widget.label,
              style: context.style16W600.copyWith(
                color: AppColors.blackColor,
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 20,
                  minFontSize: 14,
                ),
              ),
            ),
          ],
        ),
        hintText: 'Type Amount Here',
        hintStyle: context.style16W600.copyWith(
          color: Colors.grey[400],
          fontStyle: FontStyle.italic,
          fontSize: Utils.getResponsiveFontSize(
            context,
            maxFontSize: 20,
            minFontSize: 16,
          ),
        ),
        // alignLabelWithHint: true,
        // labelText: widget.label
      ),
      cursorColor: AppColors.primaryColor,
      textInputAction: widget.textInputAction,
      keyboardType: TextInputType.phone,
      validator: widget.mandatory
          ? (value) {
              if (value == null || value.trim().isEmpty) {
                return '${widget.label} is required';
              }
              return null;
            }
          : null,
    );
    //
  }
}

class AppNumberField extends StatelessWidget {
  final String label;
  final String? headingIcon;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FormFieldSetter<String> onSaved;
  final TextInputAction textInputAction;
  final bool mandatory;
  final String initialValue;
  final bool readOnly;
  final Iterable<String>? autofillHints;

  const AppNumberField({
    super.key,
    required this.label,
    this.headingIcon,
    this.suffixIcon,
    this.prefixIcon,
    required this.onSaved,
    this.textInputAction = TextInputAction.next,
    this.mandatory = true,
    this.initialValue = '',
    this.readOnly = false,
    this.autofillHints,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,

      suffixIcon: suffixIcon,
      prefixIcon: prefixIcon,
      onSaved: onSaved,
      textInputAction: textInputAction,
      keyboardType: TextInputType.number,
      obscureText: false,
      readOnly: readOnly,
      autofillHints: autofillHints,
      mandatory: mandatory,

      initialValue: initialValue,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      validator: (value) {
        if (mandatory && (value == null || value.trim().isEmpty)) {
          return '$label is required';
        }
        return null;
      },
    );
  }
}

class CNICTextField extends StatelessWidget {
  final String label;
  final String initialValue;
  final String? headingIcon;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool mandatory;
  final bool readOnly;
  final Iterable<String>? autofillHints;
  final FormFieldSetter<String> onSaved;

  const CNICTextField({
    super.key,
    required this.label,
    required this.onSaved,
    this.initialValue = '',
    this.headingIcon,
    this.prefixIcon,
    this.suffixIcon,
    this.mandatory = true,
    this.readOnly = false,
    this.autofillHints,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      mandatory: mandatory,
      readOnly: readOnly,
      initialValue: initialValue,
      autofillHints: autofillHints,
      onSaved: onSaved,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
        LengthLimitingTextInputFormatter(15),
        CNICInputFormatter(),
      ],
      validator: (value) {
        if (mandatory && (value == null || value.trim().isEmpty)) {
          return '$label is required';
        }
        if (value != null && value.length != 15) {
          return 'Invalid CNIC format';
        }
        return null;
      },
    );
  }
}
