import 'package:meridian/utils/imports.dart';

class AppTheme {
  ThemeData themeData(BuildContext context) {
    return ThemeData(
      fontFamily: 'DMSans',

      scaffoldBackgroundColor: Colors.white,

      primaryColor: AppColors.primaryColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
      ),

      dialogTheme: const DialogThemeData(
        backgroundColor: Colors.grey,
        insetPadding: EdgeInsets.all(20),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonBGColor,
          foregroundColor: Colors.white,
          textStyle: context.style18W400,
        ),
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: AppColors.primaryColor,
        textTheme: ButtonTextTheme.primary,
      ),
      cardTheme: CardThemeData(
        elevation: 3,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.all(AppColors.primaryColor),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: const Color(0xff000000)),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        // selectedIconTheme: IconThemeData(color: AppColors.primaryColor),
        // unselectedIconTheme: IconThemeData(color: Colors.black),
        // selectedLabelStyle: context.style16W500.copyWith(
        //   color: AppColors.primaryColor,
        // ),
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: Colors.black,
        showUnselectedLabels: false,
      ),

      // dropdownMenuTheme:
      //     DropdownMenuThemeData(textStyle: AppTextStyles.baseTextStyle),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Color(0xffF5F9FE),
        labelStyle: context.style14W600.copyWith(
          color: Colors.grey[600], // Colors.grey[500],
        ),
        errorStyle: context.style14W600.copyWith(color: Colors.red[600]),
        hintStyle: context.style14W600.copyWith(color: Colors.grey[600]),
        // floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelStyle: context.style16W600.copyWith(
          color: AppColors.secondaryColor,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: BorderSide(color: const Color(0xff3461FD)),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: BorderSide(color: const Color(0xff3461FD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.0),
          borderSide: BorderSide(color: const Color(0xff3461FD)),
        ),
      ),
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: AppColors.primaryColor,
      ),
    );
  }
}
