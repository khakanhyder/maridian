import 'package:flutter/cupertino.dart';
import 'package:meridian/screens/home/dashboard/security_setting/security_setting_vm.dart';
import 'package:meridian/utils/imports.dart';
import 'package:url_launcher/url_launcher.dart';

class SecuritySettingScreen extends StackedView<SecuritySettingViewModel> {
  const SecuritySettingScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    SecuritySettingViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: HomeBackGroundWidget(
        title: 'Settings',
        formChild: Card(
          elevation: 0,
          child: Padding(
            padding: 12.padX,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.spaceY,
                Container(
                  padding: 20.padAll,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(255, 255, 255, 1),
                    border: Border.all(color: Color(0xffE5E5E5)),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.17),
                        blurRadius: 7.5,
                        spreadRadius: -4,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Touch/ Face ID',
                          style: context.style16W500,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      SizedBox(
                        height: 8, //to fix height
                        child: CupertinoSwitch(
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: Color(0xffE5E5E5),
                          activeTrackColor: Colors.black,
                          value: viewModel.isBiometricEnabled,
                          onChanged: (value) {
                            viewModel.toggleBiometric(context, value);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
      bottomSheet: GestureDetector(
        onTap: () async {
          final Uri uri = Uri.parse('https://meridianent.net/privacy-policy/');
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            throw 'Could not launch https://meridianent.net/privacy-policy/';
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(color: Color(0xffC9C9C9)),
              12.spaceY,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // SvgPicture.asset('assets/home/privacy_policy.svg'),
                  // 12.spaceX,
                  Text('Privacy Policy', style: context.style18W400),
                ],
              ),
              20.spaceY,
            ],
          ),
        ),
      ),
    );
  }

  @override
  SecuritySettingViewModel viewModelBuilder(BuildContext context) {
    return SecuritySettingViewModel();
  }
}
