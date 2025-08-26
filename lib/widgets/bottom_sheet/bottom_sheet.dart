import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meridian/constants/app_colors.dart';
import 'package:meridian/utils/utils.dart';
import 'package:meridian/widgets/buttons/buttons.dart';

Future<T?> showCustomSheet<T>(
  BuildContext context, {
  required String icon,
  required String title,
  required num points,
  double? size,
  final Function(VoidCallback stopLoading)? onSubmit,
  bool isOutputRequest = false,
  List<Widget> children = const [],
  List<Color> iconGradient = const [],
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => CustomBottomSheet(
      icon: 'assets/home/$icon.svg',
      title: title,
      points: points,
      size: size,
      onSubmit: onSubmit!,
      isOutputRequest: isOutputRequest,
      iconGradient: iconGradient,
      children: children,
    ),
  );
}

class CustomBottomSheet extends StatefulWidget {
  const CustomBottomSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.points,
    required this.onSubmit,
    this.size,
    this.isOutputRequest = false,
    this.children = const [],
    this.iconGradient = const [],
  });
  final String icon;
  final String title;
  final num points;
  final double? size;
  final Function(VoidCallback stopLoading) onSubmit;

  final bool isOutputRequest;
  final List<Widget> children;
  final List<Color> iconGradient;

  @override
  State<CustomBottomSheet> createState() => _CustomBottomSheetState();
}

class _CustomBottomSheetState extends State<CustomBottomSheet> {
  bool isLoading = false;

  void startLoading() {
    setState(() {
      isLoading = true;
    });

    widget.onSubmit(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      padding: MediaQuery.of(context).viewInsets,
      child: StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: 24.padAll,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: context.pop,
                      child: Padding(
                        padding: 12.padAll,
                        child: SvgPicture.asset(
                          'assets/home/cross.svg',
                          fit: BoxFit.scaleDown,

                          color: Colors.grey[500],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: 32.padAll,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: widget.iconGradient,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: SvgPicture.asset(widget.icon, height: widget.size),
                  ),
                  20.spaceY,
                  Text(
                    '${widget.title} Request',
                    style: context.style24W600.copyWith(
                      color: AppColors.primaryColor,
                      fontSize: Utils.getResponsiveFontSize(
                        context,
                        maxFontSize: 20,
                        minFontSize: 18,
                      ),
                    ),
                  ),
                  40.spaceY,
                  Container(
                    width: double.infinity,
                    padding: 16.padAll,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primaryColor,
                          AppColors.secondaryColor,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset('assets/home/capital-pt.svg'),
                            12.spaceX,
                            Text(
                              widget.isOutputRequest
                                  ? 'Current Capital'
                                  : 'Closing Payment',
                              style: context.style24W600.copyWith(
                                color: Colors.white,
                                fontSize: Utils.getResponsiveFontSize(
                                  context,
                                  maxFontSize: 22,
                                  minFontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              widget.points.toAmount,
                              style: context.style16W600.copyWith(
                                color: Colors.white,
                                fontSize: Utils.getResponsiveFontSize(
                                  context,
                                  maxFontSize: 36,
                                  minFontSize: 32,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  40.spaceY,
                  ...widget.children,
                  44.spaceY,
                  SizedBox(
                    width: double.infinity,
                    child: AppLoadingButton(
                      isLoading: isLoading,
                      onTap: () {
                        startLoading();
                      },
                      btnLabel: 'Send Request',
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
