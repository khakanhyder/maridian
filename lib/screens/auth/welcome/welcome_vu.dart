import 'package:meridian/utils/imports.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: context.kHeight,
        width: context.kWidth,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/auth/welcome-bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: 24.padAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              64.spaceY,
              // Align(
              //   alignment: Alignment.topRight,
              //   child: SvgPicture.asset(
              //     'assets/splash/grey-logo.svg',
              //     color: Colors.white,
              //     height: 48,
              //     fit: BoxFit.scaleDown,
              //   ),
              // ),
              SvgPicture.asset(
                'assets/splash/wecome_text.svg',
                color: Colors.white,
                fit: BoxFit.scaleDown,
              ),
              Spacer(),
              60.spaceY,
              AppLoadingButton(
                color: Colors.white,
                labelColor: Colors.black,
                btnLabel: 'Get Started',
                onTap: () {
                  AppPreferences().saveKey('isNew', 'false');
                  AppRouter.pushReplacement(context, const LoginScreen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
