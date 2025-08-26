import 'package:meridian/utils/imports.dart';

class ForgotPasswordScreen extends StackedView<ForgotPasswordViewModel> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    ForgotPasswordViewModel viewModel,
    Widget? child,
  ) {
    return LoginBackGroundWidget(
      image: 'assets/auth/forgot-password.svg',
      title: 'Forgot Password',
      description: 'Enter UserID to reset your password',
      children: [formCard(viewModel, context)],
    );
  }

  Widget formCard(ForgotPasswordViewModel viewModel, BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTextField(
          headingLabel: true,
          label: 'User ID',
          prefixIcon: SvgPicture.asset(
            'assets/auth/user-id.svg',
            fit: BoxFit.scaleDown,
          ),
          onSaved: viewModel.onSaveUserName,
          textInputAction: TextInputAction.done,
          // headingIcon: 'assets/auth/user.png',
        ),
        40.spaceY,
        Row(
          children: [
            Expanded(
              child: AppOutlineButton(
                label: 'Back',
                onTap: () => AppRouter.pop(context),
                height: 52,
              ),
            ),
            32.spaceX,
            Expanded(
              child: AppLoadingButton(
                isLoading: viewModel.isBusy,
                btnLabel: 'Send',
                height: 52,
                onTap: () {
                  viewModel.onSave(context);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  ForgotPasswordViewModel viewModelBuilder(BuildContext context) {
    return ForgotPasswordViewModel();
  }
}
