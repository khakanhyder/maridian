import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/screens/home/dashboard/profile/update_bank_details/update_bank_details_vm.dart';
import 'package:meridian/widgets/background_widget/background_widget.dart';
import 'package:meridian/widgets/buttons/buttons.dart';
import 'package:meridian/widgets/fields/custom_dropdownfield.dart';
import 'package:meridian/widgets/fields/custom_text_field.dart';

import '../../../../../models/profile.dart';

class UpdateBankDetailsScreen extends StackedView<UpdateBankDetailsViewModel> {
  const UpdateBankDetailsScreen({super.key, this.profile});
  final Profile? profile;

  @override
  Widget builder(
    BuildContext context,
    UpdateBankDetailsViewModel viewModel,
    Widget? child,
  ) {
    return HomeBackGroundWidget(
      title: 'Update Bank Details',
      formChild: SingleChildScrollView(
        child: Form(
          key: viewModel.formKey,
          child: Card(
            elevation: 0,
            child: Padding(
              padding: 20.padAll,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    mandatory: false,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z\s]")),
                    ],
                    initialValue: profile?.bankAccountTitle ?? '',
                    label: 'Account Title',
                    onSaved: (value) => viewModel.accountTitle = value ?? '',
                  ),
                  20.spaceY,
                  AppNumberField(
                    mandatory: false,
                    initialValue: profile?.bankAccountNumber ?? '',
                    label: 'Account Number',
                    onSaved: (value) => viewModel.accountNum = value ?? '',
                  ),
                  20.spaceY,
                  AppTextField(
                    initialValue: profile?.bankIbanNumber ?? '',
                    label: 'IBAN Number',
                    onSaved: (value) => viewModel.ibanNum = value ?? '',
                  ),
                  20.spaceY,
                  CustomDropdownFieldF(
                    mandatory: false,
                    label: 'Bank Name',
                    items: viewModel.bankNames,
                    onChanged: viewModel.onChangeBankName,
                    itemLabel: (v) {
                      return v;
                    },
                    selectedValue: profile?.bankName,
                  ),
                  20.spaceY,
                  CustomDropdownFieldF(
                    mandatory: false,
                    label: 'Account Ownership',
                    items: viewModel.accountOwnerShips,
                    onChanged: viewModel.onChangeOwnerShip,
                    itemLabel: (v) {
                      return v;
                    },
                    selectedValue: profile?.bankAccountOwnership,
                  ),
                  32.spaceY,
                  AppLoadingButton(
                    isLoading: viewModel.isBusy,
                    onTap: () {
                      viewModel.updateBankDetails();
                    },
                    btnLabel: 'Send',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  UpdateBankDetailsViewModel viewModelBuilder(BuildContext context) {
    return UpdateBankDetailsViewModel(context);
  }
}
