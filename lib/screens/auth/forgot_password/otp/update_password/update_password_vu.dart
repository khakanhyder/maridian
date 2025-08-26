import 'package:meridian/utils/imports.dart';

class UpdatePasswordScreen extends StackedView<UpdatePasswordViewModel> {
  const UpdatePasswordScreen({super.key, required this.token});
  final String token;

  @override
  Widget builder(
    BuildContext context,
    UpdatePasswordViewModel viewModel,
    Widget? child,
  ) {
    return LoginBackGroundWidget(
      image: 'assets/auth/new-password.svg',
      title: 'Create New password',
      description: 'Set your new password so you can login.',

      children: [
        Form(
          key: viewModel.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                obscureText: viewModel.isPasswordObs,
                validator: viewModel.validatePassword,
                label: 'New Password',
                onSaved: (v) {
                  viewModel.password = v;
                },
                suffixIcon: GestureDetector(
                  onTap: viewModel.togglePasswordVisibility,
                  child: SvgPicture.asset(
                    'assets/auth/${viewModel.isPasswordObs ? 'visible-off' : 'visible'}.svg',
                    height: 20,
                    width: 20,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              20.spaceY,
              AppTextField(
                obscureText: viewModel.isNewPasswordObs,
                label: 'Confirm Password',
                validator: viewModel.validateConfirmPassword,
                textInputAction: TextInputAction.done,
                onSaved: (v) {
                  viewModel.newPassword = v;
                },
                suffixIcon: GestureDetector(
                  onTap: viewModel.toggleNewPasswordVisibility,
                  child: SvgPicture.asset(
                    'assets/auth/${viewModel.isNewPasswordObs ? 'visible-off' : 'visible'}.svg',
                    height: 20,
                    width: 20,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              40.spaceY,
              AppLoadingButton(
                isLoading: viewModel.isBusy,
                btnLabel: 'Save',
                onTap: () {
                  viewModel.updatePassword(context);
                },
              ),
              40.spaceY,
              Text('Instructions:', style: context.style20W600),
              12.spaceY,
              Utils.buildInstructions(context),
              12.spaceY,
            ],
          ),
        ),
      ],
    );
  }

  @override
  UpdatePasswordViewModel viewModelBuilder(BuildContext context) {
    return UpdatePasswordViewModel(token);
  }
}
