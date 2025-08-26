import 'package:meridian/utils/imports.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: ViewProfileScreen()),
  );
}

class ViewProfileScreen extends StackedView<ViewProfileViewModel> {
  const ViewProfileScreen({super.key, this.userId, this.isSubManager = false});
  final String? userId;
  final bool isSubManager;

  @override
  Widget builder(
    BuildContext context,
    ViewProfileViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'View Profile',
      formChild: SingleChildScrollView(
        child: Card(
          elevation: 0,
          child: Padding(
            padding: 20.padAll,
            child: viewModel.isBusy
                ? Center(
                    child: Padding(padding: 20.padAll, child: LoadingWidget()),
                  )
                : Column(
                    children: [
                      detailsHeading(context, 'Personal Details'),
                      32.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.name ?? '',
                        label: 'Name',
                        onSaved: viewModel.onSave,
                      ),
                      16.spaceY,
                      if (viewModel.profile.fatherName.existAndNotEmpty)
                        AppTextField(
                          readOnly: true,
                          mandatory: false,
                          initialValue: viewModel.profile.fatherName ?? '',
                          label: 'Father Name',
                          onSaved: viewModel.onSave,
                        ),
                      if (viewModel.profile.husbandName.existAndNotEmpty)
                        16.spaceY,
                      if (viewModel.profile.husbandName.existAndNotEmpty)
                        AppTextField(
                          readOnly: true,
                          mandatory: false,
                          initialValue: viewModel.profile.husbandName ?? '',
                          label: 'Husband name',
                          onSaved: viewModel.onSave,
                        ),

                      16.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.email ?? '',
                        label: 'Email',
                        onSaved: viewModel.onSave,
                      ),
                      16.spaceY,
                      AppNumberField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.mobile ?? '',
                        label: 'Mobile',
                        onSaved: viewModel.onSave,
                      ),
                      16.spaceY,
                      CNICTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.cnic ?? '',
                        label: 'CNIC',
                        onSaved: viewModel.onSave,
                      ),
                      16.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.address ?? '',
                        label: 'Address',
                        onSaved: viewModel.onSave,
                      ),
                      32.spaceY,
                      detailsHeading(context, 'Details of Next of Kin'),
                      32.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.nextOfKinName ?? '',
                        label: 'Next of Kin Name',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppNumberField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.nextOfKinPhone ?? '',
                        label: 'Next of Kin Contact',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      CNICTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.nextOfKinCnic ?? '',
                        label: 'Next of Kin CNIC',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.nextOfKinRelation ?? '',
                        label: 'Relation with Next of Kin',
                        onSaved: viewModel.onSave,
                      ),
                      32.spaceY,
                      detailsHeading(context, 'Bank Details'),
                      32.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.bankAccountTitle ?? '',
                        label: 'Account Title',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppNumberField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.bankAccountNumber ?? '',
                        label: 'Account Number',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.bankIbanNumber ?? '',
                        label: 'IBAN Number',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue: viewModel.profile.bankName ?? '',
                        label: 'Bank Name',
                        onSaved: viewModel.onSave,
                      ),
                      20.spaceY,
                      AppTextField(
                        readOnly: true,
                        mandatory: false,
                        initialValue:
                            viewModel.profile.bankAccountOwnership ?? '',
                        label: 'Account Ownership',
                        onSaved: viewModel.onSave,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  @override
  ViewProfileViewModel viewModelBuilder(BuildContext context) {
    return ViewProfileViewModel(context, userId, isSubManager);
  }

  Widget detailsHeading(BuildContext context, String title) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/home/profile/details.svg',
          fit: BoxFit.scaleDown,
        ),
        12.spaceX,
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.style20W500.copyWith(
              fontSize: Utils.getResponsiveFontSize(
                context,
                maxFontSize: 20,
                minFontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
