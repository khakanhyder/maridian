import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';

class Utils {
  static String formateDateTimeStamp(int timeStamp, {bool showtime = false}) {
    return showtime
        ? DateTime.fromMillisecondsSinceEpoch(
            timeStamp,
          ).format('dd-MMM-yyyy hh:mm a')
        : DateTime.fromMillisecondsSinceEpoch(timeStamp).format('dd-MMM-yyyy');
  }

  static String parseAmount(String amount) {
    return num.parse(amount).toInt().toAmount;
  }

  static num parseAmountinNum(String amount) {
    return num.parse(num.parse(amount).toStringAsFixed(0));
  }

  static String getGreetingBasedOnTime() {
    final now = DateTime.now();
    final hour = now.hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning,";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon,";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening,";
    } else {
      return "Good Night,";
    }
  }

  static double getResponsivechildAspectRatio(BuildContext context) {
    return context.kWidth < 340
        ? 0.7
        : context.kWidth >= 340 && context.kWidth < 380
        ? 0.8
        : context.kWidth >= 380 && context.kWidth < 400
        ? 0.88
        : context.kWidth >= 400 && context.kWidth < 420
        ? 0.96
        : context.kWidth >= 420 && context.kWidth < 480
        ? 1
        : 1.1;
  }

  static double getResponsiveFontSize(
    BuildContext context, {
    double minFontSize = 20,
    double maxFontSize = 36,
  }) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    const minWidth = 320.0;
    const maxWidth = 430.0;
    const minHeight = 568.0;
    const maxHeight = 1000.0;

    // Normalize factors
    final widthFactor = ((width - minWidth) / (maxWidth - minWidth)).clamp(
      0.0,
      1.0,
    );
    final heightFactor = ((height - minHeight) / (maxHeight - minHeight)).clamp(
      0.0,
      1.0,
    );

    final sizeFactor = math.min(widthFactor, heightFactor);

    return minFontSize + (maxFontSize - minFontSize) * sizeFactor;
  }

  static double getResponsiveSpacingHeight(
    BuildContext context, {
    double minHeight = 8.0,
    double maxHeight = 32.0,
  }) {
    final screenHeight = MediaQuery.of(context).size.height;

    const minScreenHeight =
        568.0; // Example value: could be a minimum screen height you'd want to design for.
    const maxScreenHeight =
        1000.0; // Example value: could be a maximum screen height you'd want to design for.

    // Calculate the height factor using linear interpolation
    final heightFactor =
        ((screenHeight - minScreenHeight) / (maxScreenHeight - minScreenHeight))
            .clamp(0.0, 1.0);

    // Return the responsive spacing
    return minHeight + (maxHeight - minHeight) * heightFactor;
  }

  static double getFormulaBasedSpacingHeight(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    final spacing = (((height - 630) / 25).floor() * 20).clamp(0, 100);
    return spacing.toDouble();
  }

  static String convertNumberToWords(num number) {
    if (number == 0) return 'zero';

    final units = [
      '',
      'one',
      'two',
      'three',
      'four',
      'five',
      'six',
      'seven',
      'eight',
      'nine',
      'ten',
      'eleven',
      'twelve',
      'thirteen',
      'fourteen',
      'fifteen',
      'sixteen',
      'seventeen',
      'eighteen',
      'nineteen',
    ];

    final tens = [
      '',
      '',
      'twenty',
      'thirty',
      'forty',
      'fifty',
      'sixty',
      'seventy',
      'eighty',
      'ninety',
    ];

    String convertBelowThousand(num numb) {
      String result = '';
      if (numb >= 100) {
        result += '${units[numb ~/ 100]} hundred';
        numb %= 100;
        if (numb > 0) result += ' and ';
      }
      if (numb >= 20) {
        result += tens[numb ~/ 10];
        if (numb % 10 > 0) result += '-${units[int.parse('$numb') % 10]}';
      } else if (numb > 0) {
        result += units[int.parse('$numb')];
      }
      return result.trim();
    }

    String result = '';

    if (number >= 1000000) {
      result += '${convertBelowThousand(number ~/ 1000000)} million ';
      number %= 1000000;
    }

    if (number >= 1000) {
      result += '${convertBelowThousand(number ~/ 1000)} thousand ';
      number %= 1000;
    }

    if (number > 0) {
      result += convertBelowThousand(number);
    }

    return result.trim().toTitleCase;
  }

  static Widget gradientDivider() {
    return Container(
      height: 1.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffE063FF).withOpacity(0.33), Color(0xff0396C7)],
        ),
      ),
    );
  }

  static Widget buildInstructions(BuildContext context) {
    final instructions = [
      'Use both uppercase and lowercase letters.',
      'Include at least one number or symbol.',
      'Make it at least 8 characters long.',
      'Ensure both fields match.',
      'Do not include spaces or the "|" character.',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: instructions.map((text) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '• ',
                style: context.style14W400.copyWith(
                  color: Colors.red[600],
                  fontSize: Utils.getResponsiveFontSize(
                    context,
                    maxFontSize: 14,
                    minFontSize: 12,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  text,
                  style: context.style14W400.copyWith(
                    color: Colors.red[600],
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 16,
                      minFontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
