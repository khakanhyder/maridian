import 'dart:ui';
import 'package:meridian/utils/imports.dart';

Future<dynamic> showAlert(BuildContext context, String title) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: CustomAlertDialog(heading: title, description: title),
      );
    },
  );
}

Future<dynamic> showGenAlert(BuildContext context, String title) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: GenericAlertDialog(heading: title, description: title),
      );
    },
  );
}

Future<dynamic> showLogoutAlert(BuildContext context) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const GenericLogoutDialog(),
      );
    },
  );
}

Future<dynamic> showAutoCirculateAlert(
  BuildContext context,
  int title,
  String dateTime,
  int remaining,
) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AutoCirculateClosingAlertDialog(
          title: title,
          dateTime: dateTime,
          remaining: remaining,
        ),
      );
    },
  );
}

class CustomAlertDialog extends StatelessWidget {
  final String heading;
  final String description;

  const CustomAlertDialog({
    super.key,
    required this.heading,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: 16.padAll,
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 28),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffF5F6F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SvgPicture.asset('assets/home/history/closing-alert.svg'),
                12.spaceY,
                Text(
                  '$heading Closed!',
                  style: context.style24W600.copyWith(
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 20,
                      minFontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: 20.padAll,
            child: Text(
              '$description Request Window \nhas been Closed!',
              style: context.style18W600.copyWith(
                fontSize: Utils.getResponsiveFontSize(
                  context,
                  maxFontSize: 16,
                  minFontSize: 12,
                ),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: 16.padAll,
            child: AppLoadingButton(
              btnLabel: 'Close',
              onTap: () => AppRouter.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

class GenericAlertDialog extends StatelessWidget {
  final String heading;
  final String description;

  const GenericAlertDialog({
    super.key,
    required this.heading,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: 16.padAll,
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 28),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffF5F6F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SvgPicture.asset('assets/home/alert.svg'),
                12.spaceY,
                Padding(
                  padding: 12.padX,
                  child: Text(
                    heading,
                    textAlign: TextAlign.center,
                    style: context.style24W600.copyWith(
                      fontSize: Utils.getResponsiveFontSize(
                        context,
                        maxFontSize: 20,
                        minFontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Padding(
          //   padding: 20.padAll,
          //   child: Text(
          //     '$description Request Window has been Closed!',
          //     style: context.style18W600,
          //     textAlign: TextAlign.center,
          //   ),
          // ),
          Padding(
            padding: 16.padAll,
            child: AppLoadingButton(
              btnLabel: 'Close',
              onTap: () => AppRouter.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

class AutoCirculateClosingAlertDialog extends StatelessWidget {
  final String dateTime;
  final int title;
  final int remaining;

  const AutoCirculateClosingAlertDialog({
    super.key,
    required this.dateTime,
    required this.title,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: 16.padAll,
            padding: const EdgeInsets.fromLTRB(8, 16, 8, 28),
            width: double.infinity,
            decoration: BoxDecoration(
              // color: const Color(0xffF5F6F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // SvgPicture.asset('assets/home/alert.svg'),
                12.spaceY,
                Padding(
                  padding: 12.padX,
                  child: Text(
                    'You have selected on',
                    textAlign: TextAlign.center,
                    style: context.style24W600.copyWith(
                      fontSize: Utils.getResponsiveFontSize(
                        context,
                        maxFontSize: 20,
                        minFontSize: 16,
                      ),
                    ),
                  ),
                ),
                Text(
                  dateTime,
                  style: context.style24W600.copyWith(
                    color: AppColors.secondaryColor,
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 20,
                      minFontSize: 16,
                    ),
                  ),
                ),
                headingCard(context, title),
                Text(
                  'Remaining auto rollover closing :  $remaining',
                  style: context.style24W600.copyWith(
                    color: AppColors.secondaryColor,
                    fontSize: Utils.getResponsiveFontSize(
                      context,
                      maxFontSize: 18,
                      minFontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Padding(
          //   padding: 20.padAll,
          //   child: Text(
          //     '$description Request Window has been Closed!',
          //     style: context.style18W600,
          //     textAlign: TextAlign.center,
          //   ),
          // ),
          Padding(
            padding: 16.padAll,
            child: AppLoadingButton(
              btnLabel: 'Close',
              onTap: () => AppRouter.pop(context),
            ),
          ),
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

class GenericLogoutDialog extends StatelessWidget {
  const GenericLogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        elevation: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: 16.padAll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  20.spaceY,
                  Text('Logout !', style: context.style20W600),
                  12.spaceY,
                  Text(
                    'Are you sure you want to logout ?',
                    style: context.style16W600,
                  ),
                  40.spaceY,
                  Row(
                    children: [
                      Expanded(
                        child: AppOutlineButton(
                          height: 48,
                          label: 'Cancel',
                          onTap: () => AppRouter.pop(context),
                        ),
                      ),
                      32.spaceX,
                      Expanded(
                        child: AppLoadingButton(
                          height: 48,
                          btnLabel: 'Log out',
                          onTap: () async {
                            String? username = await AppPreferences().getKey(
                              'username',
                            );
                            AppPreferences().deleteKey('login-data');
                            APIClient().setAuthToken(null);
                            AppRouter.pushAndPopUntilHome(
                              context,
                              LoginScreen(username: username),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  20.spaceY,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
