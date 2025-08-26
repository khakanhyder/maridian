import 'package:meridian/utils/imports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<Color?> _textColorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _textColorAnimation =
        ColorTween(begin: AppColors.primaryColor, end: Colors.white).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.2, 1.0, curve: Curves.easeIn),
          ),
        );

    _controller.forward();
    Future.delayed(const Duration(seconds: 2), () {
      onCheckLogin();
    });
  }

  onCheckLogin() async {
    String? isNew = await AppPreferences().getKey('isNew');

    LoginData? loginData = await AppPreferences().getLoginData();
    if (loginData != null) {
      if (loginData.accessToken != null) {
        APIClient().setAuthToken(loginData.accessToken);
        AppRouter.pushReplacement(context, const HomeScreen());
      }
    } else {
      if (isNew == 'true' || isNew == null) {
        AppRouter.pushReplacement(context, const WelcomeScreen());
      } else {
        AppRouter.pushReplacement(context, const LoginScreen());
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          double progress = _animation.value;

          return Stack(
            children: [
              CustomPaint(
                painter: ArcPainter(progress, true, AppColors.primaryColor),
                size: Size(context.kWidth, context.kHeight),
              ),

              CustomPaint(
                painter: ArcPainter(progress, false, AppColors.primaryColor),
                size: Size(context.kWidth, context.kHeight),
              ),

              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.2, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: _textColorAnimation.value == AppColors.primaryColor
                      ? SvgPicture.asset(
                          'assets/splash/m-logo.svg',
                          key: const ValueKey('one'),
                          color: _textColorAnimation.value,
                        )
                      : Row(
                          key: const ValueKey('two'),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/splash/m-logo.svg',
                              color: _textColorAnimation.value,
                            ),
                            SvgPicture.asset(
                              'assets/splash/meridian.svg',
                              color: _textColorAnimation.value,
                            ),
                          ],
                        ),
                ),

                // _textColorAnimation.value == AppColors.primaryColor
                //     ? SvgPicture.asset(
                //         'assets/splash/m-logo.svg',
                //         color: _textColorAnimation.value,
                //       )
                //     : Row(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         children: [
                //           SvgPicture.asset(
                //             'assets/splash/m-logo.svg',
                //             color: _textColorAnimation.value,
                //           ),
                //           SvgPicture.asset(
                //             'assets/splash/meridian.svg',
                //             color: _textColorAnimation.value,
                //           ),
                //         ],
                //       ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// Custom painter for arcs
class ArcPainter extends CustomPainter {
  final double progress;
  final bool isTop;
  final Color color;

  ArcPainter(this.progress, this.isTop, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    double height = size.height * 0.8 * progress;
    double curveDepth = 80 * (1.5 - progress); // smooth curve

    if (isTop) {
      path.moveTo(0, 0);
      path.lineTo(0, height);
      path.quadraticBezierTo(
        size.width / 4,
        height + curveDepth,
        size.width,
        height,
      );
      path.lineTo(size.width, 0);
      path.close();
    } else {
      path.moveTo(0, size.height);
      path.lineTo(0, size.height - height);
      path.quadraticBezierTo(
        size.width / 2,
        size.height - height - curveDepth,
        size.width,
        size.height - height,
      );
      path.lineTo(size.width, size.height);
      path.close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ArcPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
