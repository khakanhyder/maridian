import 'package:flutter/services.dart';
import 'package:meridian/utils/imports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meridian APP'.toUpperCase(),
      theme: AppTheme().themeData(context),
      home: const CautionScreen(),
    );
  }
}

class CautionScreen extends StackedView<CautionViewModel> {
  const CautionScreen({super.key});

  @override
  Widget builder(
    BuildContext context,
    CautionViewModel viewModel,
    Widget? child,
  ) {
    return LoginBackGroundWidget(
      showBackButton: false,
      image: 'assets/auth/caution.svg',
      title: 'Caution !',
      description: 'Enter the details below to open the dashboard',
      children: [
        viewModel.isLoadingData
            ? const LoadingWidget()
            : Form(
                key: viewModel.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: 12.padLeft,
                      child: Text(
                        'Select one to continue.',
                        style: context.style16W400,
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<SelectionType>(
                            fillColor: MaterialStateProperty.all(
                              AppColors.buttonBGColor,
                            ),
                            contentPadding: 0.padAll,
                            title: Text('Father', style: context.style14W500),
                            value: SelectionType.father,
                            groupValue: viewModel.selectedType,
                            onChanged: (value) {
                              viewModel.selectedType = value!;
                              viewModel.notifyListeners();
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<SelectionType>(
                            fillColor: MaterialStateProperty.all(
                              AppColors.buttonBGColor,
                            ),
                            contentPadding: 0.padAll,
                            title: Text('Husband', style: context.style14W500),
                            value: SelectionType.husband,
                            groupValue: viewModel.selectedType,
                            onChanged: (value) {
                              viewModel.selectedType = value!;
                              viewModel.notifyListeners();
                            },
                          ),
                        ),
                      ],
                    ),
                    8.spaceY,
                    if (viewModel.selectedType == SelectionType.father) ...[
                      AppTextField(
                        validator: (p0) {
                          if (!p0.existAndNotEmpty) {
                            return 'Field is required';
                          }
                          return null;
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[a-zA-Z\s]"),
                          ),
                        ],
                        initialValue: viewModel.profile.fatherName ?? '',
                        label: 'Father Name',
                        onSaved: viewModel.saveFatherName,
                      ),
                      16.spaceY,
                    ],
                    if (viewModel.selectedType == SelectionType.husband) ...[
                      AppTextField(
                        validator: (p0) {
                          if (!p0.existAndNotEmpty) {
                            return 'Field is required';
                          }
                          return null;
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[a-zA-Z\s]"),
                          ),
                        ],
                        initialValue: viewModel.profile.husbandName ?? '',
                        label: 'Husband Name',
                        onSaved: viewModel.saveHusbandName,
                      ),
                      16.spaceY,
                    ],

                    AppNumberField(
                      initialValue: viewModel.profile.mobile ?? '',
                      label: 'Mobile No.',
                      onSaved: viewModel.saveMobileNo,
                    ),
                    16.spaceY,
                    CNICTextField(
                      initialValue: viewModel.profile.cnic ?? '',
                      label: 'CNIC',
                      onSaved: viewModel.saveCnic,
                    ),
                    16.spaceY,
                    AppTextField(
                      mandatory: false,
                      initialValue: viewModel.profile.address ?? '',
                      label: 'Address',
                      onSaved: viewModel.saveAddress,
                    ),
                    16.spaceY,
                    AppTextField(
                      initialValue: viewModel.profile.nextOfKinName ?? '',
                      label: 'Next of Kin Name',
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z\s]"),
                        ),
                      ],
                      onSaved: viewModel.saveNextOfKin,
                    ),
                    16.spaceY,
                    AppNumberField(
                      initialValue: viewModel.profile.nextOfKinPhone ?? '',
                      label: 'Next of Kin Mobile',
                      onSaved: viewModel.saveNextOfKinMobile,
                    ),
                    16.spaceY,

                    CNICTextField(
                      initialValue: viewModel.profile.nextOfKinCnic ?? '',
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
                      initialValue: viewModel.profile.nextOfKinRelation ?? '',
                      label: 'Relation with Next of Kin',
                      onSaved: viewModel.saveRelationWithNOK,
                      textInputAction: TextInputAction.done,
                    ),

                    36.spaceY,
                    Row(
                      children: [
                        // Expanded(
                        //   child: AppOutlineButton(
                        //     label: 'Skip',
                        //     onTap: () {
                        //       AppRouter.pushReplacement(
                        //         context,
                        //         const HomeScreen(),
                        //       );
                        //     },
                        //   ),
                        // ),
                        20.spaceX,
                        Expanded(
                          child: AppLoadingButton(
                            isLoading: viewModel.isBusy,
                            btnLabel: 'Next',
                            onTap: () {
                              viewModel.onUpdate();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ],
    );
  }

  @override
  CautionViewModel viewModelBuilder(BuildContext context) {
    return CautionViewModel(context);
  }

  Widget header(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SvgPicture.asset('assets/home/caution-header1.svg', fit: BoxFit.cover),
        Positioned(
          top: context.kHeight / 10,
          child: SvgPicture.asset(
            'assets/home/caution.svg',
            fit: BoxFit.scaleDown,
          ),
        ),
        Positioned(
          top: context.kHeight / 10 + 100,
          child: Text(
            'Caution !',
            style: context.style20W500.copyWith(
              fontSize: 38,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          top: context.kHeight / 10 + 160,
          child: Text(
            'Enter the details below to \nopen the dashboard.',
            textAlign: TextAlign.center,
            style: context.style22W400.copyWith(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
