import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:meridian/utils/utils.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../utils/app_router.dart';
import '../../../../../../widgets/buttons/buttons.dart';

class Referece {
  String name;
  String mobile;
  String relation;
  String aCD;

  Referece(this.name, this.mobile, this.relation, this.aCD);
}

Future<dynamic> showRefAlert(BuildContext context, Referece referece) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: RefIdAlertDialog(referece: referece),
      );
    },
  );
}

class RefIdAlertDialog extends StatelessWidget {
  final Referece referece;

  const RefIdAlertDialog({super.key, required this.referece});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: 36.padAll,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 16,
      child: Padding(
        padding: 20.padAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'User Info',
              style: context.style20W600.copyWith(
                color: AppColors.secondaryColor,
              ),
            ),
            20.spaceY,
            detailRow(context, 'Full Name', referece.name),
            divider(),
            detailRow(context, 'Mobile No.', referece.mobile),
            divider(),
            detailRow(context, 'Relation', referece.relation),
            divider(),
            detailRow(context, 'ACD', referece.aCD),
            divider(),
            20.spaceY,
            AppLoadingButton(
              btnLabel: 'Close',
              onTap: () => AppRouter.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Divider divider() {
    return const Divider(thickness: 2, color: Color(0xffD9D9D9));
  }

  Widget detailRow(BuildContext context, String title, String value) {
    return Padding(
      padding: 8.padY,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.style14W600.copyWith(color: const Color(0xff848384)),
          ),
          12.spaceX,
          Text(value, style: context.style16W600),
        ],
      ),
    );
  }

  Widget headingCard(BuildContext context, int title) {
    return Card(
      color: AppColors.primaryColor,
      margin: 20.padY,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$title',
            style: context.style24W400.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 80,
                minFontSize: 60,
              ),
              color: Colors.white,
            ),
          ),
          28.spaceX,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Upcoming Closing',
                style: context.style24W600.copyWith(
                  color: Colors.white,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 22,
                    minFontSize: 20,
                  ),
                ),
              ),
              4.spaceY,
              Text(
                'Equivalent ${title % 2 == 0 ? 4 : 6} months',
                style: context.style20W400.copyWith(
                  color: Colors.white,
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 20,
                    minFontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
