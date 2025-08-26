import 'package:flutter/material.dart';

class AppRouter {
  static Route createClassyRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right to left
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var fade = Tween<double>(begin: 1.0, end: 1.0).animate(animation);

        return FadeTransition(
          opacity: fade,
          child:
              SlideTransition(position: animation.drive(tween), child: child),
        );
      },
    );
  }

  static void push(BuildContext context, Widget page) {
    Navigator.of(context).push(createClassyRoute(page));
  }

  static void pop(BuildContext context) {
    Navigator.of(context).pop();
  }

  static void pushReplacement(BuildContext context, Widget page) {
    Navigator.of(context).pushReplacement(createClassyRoute(page));
  }

  static void pushAndPopUntilHome(BuildContext context, Widget page) {
    Navigator.of(context).pushAndRemoveUntil(
      createClassyRoute(page),
      (route) => false,
    );
  }
}
