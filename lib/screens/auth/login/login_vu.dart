import 'package:flutter/services.dart';
import 'package:meridian/utils/imports.dart';

class LoginScreen extends StackedView<LoginViewModel> {
  const LoginScreen({super.key, this.username});
  final String? username;

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return LoginBackGroundWidget(
      title: 'Welcome back to Login!',
      description: 'Please proceed to log in to your account',
      image: 'assets/auth/login.svg',
      showBackButton: false,
      children: [loginContent(viewModel, context)],
    );
  }

  Widget loginContent(LoginViewModel viewModel, BuildContext context) {
    return Form(
      key: viewModel.formKey,
      child: AutofillGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              headingLabel: false,
              mandatory: false,
              // initialValue: 'T50095', //username ?? '', //'T50095', //'LXWZVB',
              autofillHints: [AutofillHints.newUsername],
              onSaved: viewModel.onSaveUserName,
              onChanged: viewModel.onChangeUsername,
              keyboardType: TextInputType.emailAddress,
              label: 'User ID',
              prefixIcon: SvgPicture.asset(
                'assets/auth/user-id.svg',
                fit: BoxFit.scaleDown,
              ),
              suffixIcon: viewModel.isCheckingUsername
                  ? Padding(
                      padding: 12.padAll,
                      child: CircularProgressIndicator(
                        constraints: BoxConstraints(
                          maxHeight: 16,
                          minHeight: 8,
                        ),
                        strokeWidth: 2,
                      ),
                    )
                  : viewModel.isUsernameValid
                  ? SvgPicture.asset(
                      'assets/auth/check.svg',
                      height: 12,
                      width: 12,
                      fit: BoxFit.scaleDown,
                    )
                  : Icon(Icons.close, size: 16, color: Colors.red[600]),
            ),
            20.spaceY,
            AppTextField(
              mandatory: false,
              // initialValue: 'DFL175TR', // DFL175TR //'UYSF54PQ'
              headingLabel: false,
              onSaved: viewModel.onGetPassword,
              autofillHints: [AutofillHints.password],
              keyboardType: TextInputType.visiblePassword,
              label: 'Password',
              prefixIcon: SvgPicture.asset(
                'assets/auth/lock.svg',
                fit: BoxFit.scaleDown,
              ),
              textInputAction: TextInputAction.done,
              obscureText: viewModel.isPasswordVisible,
              suffixIcon: GestureDetector(
                onTap: viewModel.togglePasswordVisibility,
                child: SvgPicture.asset(
                  'assets/auth/${viewModel.isPasswordVisible ? 'visible-off' : 'visible'}.svg',
                  height: 20,
                  width: 20,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
            32.spaceY,
            Row(
              children: [
                Expanded(child: customCheckox(context, viewModel)),

                GestureDetector(
                  onTap: () {
                    AppRouter.push(context, const ForgotPasswordScreen());
                  },
                  child: Text(
                    'Forgot Password?',
                    style: context.style12W600.copyWith(
                      color: AppColors.buttonBGColor,
                    ),
                  ),
                ),
              ],
            ),
            52.spaceY,
            AppLoadingButton(
              isLoading: viewModel.isBusy,
              btnLabel: 'Login',
              onTap: () {
                TextInput.finishAutofillContext();
                viewModel.login(context);
              },
            ),
            if (viewModel.canCheckBiometrics) ...[
              32.spaceY,
              Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: () {
                    viewModel.onTapFingerprint();
                  },
                  child: Icon(
                    Icons.fingerprint,
                    size: 64,
                    color: AppColors.blackColor,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(BuildContext context) {
    return LoginViewModel(context);
  }

  Widget customCheckox(BuildContext context, LoginViewModel viewModel) {
    return GestureDetector(
      onTap: () {
        viewModel.toggleSignedIn();
      },
      child: Padding(
        padding: 8.padX,
        child: Row(
          children: [
            Container(
              height: 16,
              width: 16,
              decoration: BoxDecoration(
                color: viewModel.isRemeberMe
                    ? AppColors.buttonBGColor
                    : Colors.white,
                border: Border.all(color: AppColors.buttonBGColor, width: 0.5),
                borderRadius: BorderRadius.circular(3),
              ),
              child: viewModel.isRemeberMe || username != null
                  ? Center(
                      child: SvgPicture.asset(
                        'assets/auth/check.svg',
                        // color: AppColors.buttonBGColor,
                        height: 6,
                        width: 6,
                        fit: BoxFit.scaleDown,
                      ),
                    )
                  : null,
            ),
            8.spaceX,
            Text(
              'Remember me',
              style: context.style12W500.copyWith(color: AppColors.blackColor),
            ),
          ],
        ),
      ),
    );
  }

  // Widget loginHeader(BuildContext context) {
  //   return Stack(
  //     alignment: Alignment.center,
  //     children: [
  //       Image.asset(
  //         'assets/auth/auth-header.png',
  //         fit: BoxFit.cover,
  //       ),
  //       Positioned(
  //         top: 60,
  //         left: 32,
  //         child: Image.asset(
  //           'assets/tfs-logo.png',
  //           width: context.kWidth / 5,
  //         ),
  //       ),
  //       Column(
  //         children: [
  //           Text(
  //             'Welcome',
  //             style: context.style20W400.copyWith(
  //               fontSize: Utils.getResponsiveFontSize(context,
  //                   maxFontSize: 46, minFontSize: 28),
  //               color: Colors.white,
  //             ),
  //           ),
  //           Text(
  //             'Login to Your Account',
  //             style: context.style20W400.copyWith(
  //                 color: Colors.white,
  //                 fontSize: Utils.getResponsiveFontSize(context,
  //                     maxFontSize: 20, minFontSize: 16)),
  //           ),
  //         ],
  //       ),
  //     ],
  //   );
  // }
}
