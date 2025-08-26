import 'package:meridian/utils/imports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: SessionManager.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Meridian',
      theme: AppTheme().themeData(context),
      // home: const InitScreenLauncher(),
      home: const SplashScreen(),
    );
  }
}
