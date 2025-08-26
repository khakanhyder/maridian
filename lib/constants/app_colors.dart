import 'package:meridian/utils/imports.dart';

abstract class AppColors {
  // static const Color primaryColor = Color.fromARGB(255, 215, 68, 11);
  // static const Color secondaryColor = Color.fromARGB(255, 219, 152, 134);
  // static const Color buttonBGColor = Color.fromARGB(255, 209, 159, 134);
  static const Color primaryColor = Color(0xff0A509E);
  static const Color secondaryColor = Color(0xff099BEE);
  static const Color buttonBGColor = Color(0xff0396C7);
  // static const Color buttonBGColor = Color(0xffFFC20E);
  static const Color blackColor = Color(0xff000000);
  static const Gradient gradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static const Gradient reverseGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static const List<Color> gradientColors = [
    Color(0xff00A3FF),
    Color(0xffff84fd),
  ];
}
