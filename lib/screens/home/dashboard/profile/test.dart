// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Classy Transitions',
//       theme: ThemeData(primarySwatch: Colors.indigo),
//       home: const HomeScreen(),
//     );
//   }
// }

// // Route createClassyRoute(Widget page) {
// //   return PageRouteBuilder(
// //     transitionDuration: const Duration(milliseconds: 600), // slower transition
// //     reverseTransitionDuration: const Duration(milliseconds: 600),
// //     pageBuilder: (context, animation, secondaryAnimation) => page,
// //     transitionsBuilder: (context, animation, secondaryAnimation, child) {
// //       const begin = Offset(0.0, 1.0);
// //       const end = Offset.zero;
// //       const curve = Curves.easeInOut;

// //       var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
// //       var fade = Tween<double>(begin: 0.0, end: 1.0).animate(animation);

// //       return FadeTransition(
// //         opacity: fade,
// //         child: SlideTransition(position: animation.drive(tween), child: child),
// //       );
// //     },
// //   );
// // }

// Route createClassyRoute(Widget page) {
//   return PageRouteBuilder(
//     transitionDuration: const Duration(milliseconds: 600),
//     reverseTransitionDuration: const Duration(milliseconds: 600),
//     pageBuilder: (context, animation, secondaryAnimation) => page,
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(1.0, 0.0); // From right to left
//       const end = Offset.zero;
//       const curve = Curves.easeInOut;

//       var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//       var fade = Tween<double>(begin: 0.0, end: 1.0).animate(animation);

//       return FadeTransition(
//         opacity: fade,
//         child: SlideTransition(position: animation.drive(tween), child: child),
//       );
//     },
//   );
// }

// // Base screen with button to show bottom sheet
// class BaseScreen extends StatelessWidget {
//   final String title;
//   final Widget? nextScreen;

//   const BaseScreen({super.key, required this.title, this.nextScreen});

//   void _showBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) => Container(
//         height: 200,
//         padding: const EdgeInsets.all(16),
//         child: const Center(
//           child: Text("Hello from the Bottom Sheet!",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(title)),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // ElevatedButton(
//             //   onPressed: () => _showBottomSheet(context),
//             //   child: const Text('Show Bottom Sheet'),
//             // ),
//             if (nextScreen != null) ...[
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () =>
//                     Navigator.of(context).push(createClassyRoute(nextScreen!)),
//                 child: const Text('Go to Next Screen'),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) =>
//       const BaseScreen(title: "Home", nextScreen: ProfileScreen());
// }

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) =>
//       const BaseScreen(title: "Profile", nextScreen: SettingsScreen());
// }

// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) =>
//       const BaseScreen(title: "Settings", nextScreen: AboutScreen());
// }

// class AboutScreen extends StatelessWidget {
//   const AboutScreen({super.key});

//   @override
//   Widget build(BuildContext context) => const BaseScreen(title: "About");
// }
