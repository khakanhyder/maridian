import 'package:flutter/services.dart';
import 'package:meridian/utils/imports.dart';

import 'package:meridian/models/profile.dart';
import 'package:meridian/screens/home/dashboard/profile/update_profile/update_profile_vm.dart';

class UpdateProfileScreen extends StackedView<UpdateProfileViewModel> {
  const UpdateProfileScreen({super.key, this.profile});
  final Profile? profile;

  @override
  Widget builder(
    BuildContext context,
    UpdateProfileViewModel viewModel,
    Widget? child,
  ) {
    return PopScope(
      child: Scaffold(
        body: HomeBackGroundWidget(
          isLocalImage: viewModel.pickedFile != null,
          headingIcon: viewModel.pickedFile != null
              ? viewModel.pickedFile?.path
              : profile?.profileImageCompleteUrl,
          onTapHeadingIcon: viewModel.isUploading
              ? null
              : () {
                  viewModel.pickImageAndUpload();
                  debugPrint('onTapHeadingIcon');
                },
          title: 'Update Profile',
          formChild: SingleChildScrollView(
            child: Form(
              key: viewModel.formKey,
              child: Padding(
                padding: 16.padAll,
                child: Column(
                  children: [
                    if (viewModel.isUploading)
                      Padding(padding: 8.padAll, child: LoadingWidget()),

                    16.spaceY,
                    AppTextField(
                      initialValue: viewModel.profile?.email ?? '',
                      label: 'Email',
                      validator: viewModel.validateEmail,
                      onSaved: viewModel.saveEmail,
                    ),
                    16.spaceY,
                    AppNumberField(
                      initialValue: viewModel.profile?.mobile ?? '',
                      label: 'Mobile No.',
                      onSaved: viewModel.saveMobileNo,
                    ),
                    16.spaceY,
                    AppTextField(
                      mandatory: false,
                      initialValue: viewModel.profile?.address ?? '',
                      label: 'Address',
                      onSaved: viewModel.saveAddress,
                    ),
                    32.spaceY,
                    Row(
                      children: [
                        SvgPicture.asset(
                          'assets/home/profile/details.svg',
                          fit: BoxFit.scaleDown,
                        ),
                        12.spaceX,
                        Text(
                          'Details of Next of Kin',
                          style: context.style20W600.copyWith(
                            color: AppColors.primaryColor,
                            fontSize: Utils.getResponsiveFontSize(
                              context,
                              maxFontSize: 20,
                              minFontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    32.spaceY,
                    AppTextField(
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z\s]"),
                        ),
                      ],
                      initialValue: viewModel.profile?.nextOfKinName ?? '',
                      label: 'Next of Kin Name',
                      onSaved: viewModel.saveNOK,
                    ),
                    16.spaceY,
                    AppNumberField(
                      initialValue: viewModel.profile?.nextOfKinPhone ?? '',
                      label: 'Next of Kin Contact',
                      onSaved: viewModel.saveNOKMobile,
                    ),
                    16.spaceY,
                    CNICTextField(
                      initialValue: viewModel.profile?.nextOfKinCnic ?? '',
                      label: 'Next of Kin CNIC',
                      onSaved: viewModel.saveNOKCNIC,
                    ),
                    16.spaceY,
                    AppTextField(
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z\s]"),
                        ),
                      ],
                      initialValue: viewModel.profile?.nextOfKinRelation ?? '',
                      label: 'Relation with Next of Kin',
                      onSaved: viewModel.saveRelationWithNOK,
                      textInputAction: TextInputAction.done,
                    ),
                    48.spaceY,
                    SizedBox(
                      width: context.kWidth,
                      child: AppLoadingButton(
                        isLoading: viewModel.isBusy,
                        btnLabel: 'Update',
                        onTap: viewModel.isUploading
                            ? null
                            : () {
                                viewModel.onUpdate();
                              },
                      ),
                    ),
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
  UpdateProfileViewModel viewModelBuilder(BuildContext context) {
    return UpdateProfileViewModel(context, profile);
  }

  Widget profileHeader(BuildContext context, dynamic Function()? callBack) {
    return Container(
      width: context.kWidth,
      decoration: const BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            8.spaceY,
            Row(
              children: [
                AppBackButton(onTap: callBack),
                28.spaceX,
                Text(
                  'Update profile',
                  style: context.style20W400.copyWith(color: Colors.white),
                ),
              ],
            ),
            20.spaceY,
            const Align(
              alignment: Alignment.center,
              child: ImageWidget(size: 76),
            ),
          ],
        ),
      ),
    );
  }
}
