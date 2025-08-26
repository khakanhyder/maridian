import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meridian/utils/app_router.dart';
import 'package:meridian/utils/utils.dart';
import '../../constants/app_colors.dart';

class AppLoadingButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoading;
  final String btnLabel;
  final Color labelColor;
  final bool expanded;
  final BoxShape shape;
  final Color? color;
  final bool disabled;
  final double height;

  const AppLoadingButton({
    super.key,
    this.onTap,
    required this.btnLabel,
    this.labelColor = Colors.white,
    this.isLoading = false,
    this.expanded = false,
    this.disabled = false,
    this.color,
    this.height = 48,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading || disabled ? null : onTap,
      child: Container(
        // width: shape == BoxShape.circle
        //     ? 75
        //     : !expanded
        //         ? MediaQuery.of(context).size.width * 0.5
        //         : null,
        height: height,
        // shape == BoxShape.circle ? 75 : 56,
        decoration: BoxDecoration(
          color: onTap == null
              ? Colors.grey[500]
              : color ?? AppColors.buttonBGColor,
          // gradient: color != null ? null : AppColors.gradient,
          shape: shape,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              color: Color(0xff0396C7).withOpacity(0.5),
              blurRadius: 22,
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 28,
                  width: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  btnLabel,
                  style: context.style16W500.copyWith(color: labelColor),
                  textAlign: TextAlign.center,
                ),
        ),
      ),
    );
  }
}

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 48,
      left: 20,
      child: GestureDetector(
        onTap: () => AppRouter.pop(context),
        child: Padding(
          padding: 8.padAll,
          child: SvgPicture.asset('assets/auth/arrow-left.svg', width: 32),
        ),
      ),
    );
  }
}

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => AppRouter.pop(context),
      child: Padding(
        padding: 8.padAll,
        child: SvgPicture.asset(
          'assets/home/back-btn.svg',
          width: 32,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}

class AppOutlineButton extends StatelessWidget {
  final String label;
  final double height;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const AppOutlineButton({
    super.key,
    required this.label,
    this.height = 56,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: AppColors.blackColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: padding,
        ),
        onPressed: onTap,
        child: Text(
          label.toCapitalized,
          style: context.style16W500.copyWith(color: AppColors.blackColor),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class ViewAllButton extends StatelessWidget {
  final VoidCallback? onTap;

  const ViewAllButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: 12.padAll,
        decoration: BoxDecoration(
          color: const Color(0xffF5F6F6),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.secondaryColor, width: 1),
        ),
        child: Center(
          child: Text(
            "View All",
            style: context.style14W600.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 16,
                minFontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
