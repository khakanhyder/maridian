import 'package:meridian/utils/imports.dart';
import 'package:meridian/screens/home/dashboard/change_password/change_password_vm.dart';

class ChangePasswordScreen extends StackedView<ChangePasswordViewModel> {
  const ChangePasswordScreen({
    super.key,
    this.showActions = true,
    this.popScreen = false,
  });
  final bool showActions;
  final bool popScreen;

  @override
  Widget builder(
    BuildContext context,
    ChangePasswordViewModel viewModel,
    Widget? child,
  ) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        AppRouter.pushAndPopUntilHome(context, HomeScreen());
      },
      child: HomeBackGroundWidget(
        showBackButton: showActions,
        action: showActions ? null : SizedBox.shrink(),
        title: 'Change Password',
        formChild: Form(
          key: viewModel.formKey,
          child: Card(
            elevation: 0,
            color: Colors.white,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextField(
                      obscureText: viewModel.isCurrentPasswordObs,
                      label: 'Current Password',
                      prefixIcon: SvgPicture.asset(
                        'assets/auth/lock.svg',
                        fit: BoxFit.scaleDown,
                      ),
                      onSaved: viewModel.onSaveCurrentPassword,
                      suffixIcon: GestureDetector(
                        onTap: viewModel.toggleCurrentPasswordVisibility,
                        child: SvgPicture.asset(
                          'assets/auth/${viewModel.isCurrentPasswordObs ? 'visible-off' : 'visible'}.svg',
                          height: 20,
                          width: 20,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                    20.spaceY,
                    AppTextField(
                      obscureText: viewModel.isPasswordObs,
                      prefixIcon: SvgPicture.asset(
                        'assets/auth/lock.svg',
                        fit: BoxFit.scaleDown,
                      ),
                      label: 'New Password',

                      onSaved: viewModel.onSavePassword,
                      validator: viewModel.validatePassword,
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
                      prefixIcon: SvgPicture.asset(
                        'assets/auth/lock.svg',
                        fit: BoxFit.scaleDown,
                      ),
                      textInputAction: TextInputAction.done,
                      onSaved: viewModel.onSaveNewPassword,
                      validator: viewModel.validateConfirmPassword,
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
                      btnLabel: 'Update',
                      onTap: () {
                        viewModel.updatePassword(context);
                      },
                    ),
                    40.spaceY,
                    Text('Instructions:', style: context.style20W600),
                    12.spaceY,
                    Utils.buildInstructions(context),
                    20.spaceY,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  ChangePasswordViewModel viewModelBuilder(BuildContext context) {
    return ChangePasswordViewModel();
  }
}
