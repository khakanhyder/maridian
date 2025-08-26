import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/screens/home/home_vu.dart';
import 'package:meridian/utils/app_router.dart';

import '../../../models/profile.dart';
import '../../../services/api_client.dart';

class CautionViewModel extends BaseViewModel {
  SelectionType selectedType = SelectionType.father;
  final formKey = GlobalKey<FormState>();
  APIClient apiClient = APIClient();
  Profile profile = Profile();
  BuildContext context;
  String? fatherName;
  String? husbandName;
  String? mobileNo;
  String? cnic;
  String? nextOfKin;
  String? nextOfKinMobile;
  String? address;
  String? nextOfKincnic;
  String? nextOfKinRelation;
  bool isLoadingData = true;

  CautionViewModel(this.context) {
    onGetCautionData();
  }

  onGetCautionData() async {
    final response = await apiClient.get<Profile>(
      endPoint: 'user/view-profile',
      fromJson: Profile.fromJson,
    );
    if (response.status == 'Ok') {
      if (response.data != null) {
        profile = response.data!;
        if (profile.fatherName != null) {
          selectedType = SelectionType.father;
        } else if (profile.husbandName != null) {
          selectedType = SelectionType.husband;
        }
      }
    } else {
      context.showErrorSnack('${response.message}');
    }
    isLoadingData = false;
    notifyListeners();
  }

  void saveFatherName(String? value) => fatherName = value?.trim();

  void saveHusbandName(String? value) => husbandName = value?.trim();

  void saveMobileNo(String? value) => mobileNo = value?.trim();

  void saveCnic(String? value) => cnic = value?.trim();

  void saveNextOfKin(String? value) => nextOfKin = value?.trim();

  void saveNextOfKinMobile(String? value) => nextOfKinMobile = value?.trim();
  void saveNOKCNIC(String? value) => nextOfKincnic = cnic?.trim();
  void saveRelationWithNOK(String? value) => nextOfKinRelation = value?.trim();

  void saveAddress(String? value) => address = value?.trim();

  String? validateField(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  onUpdate() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();

      setBusy(true);

      final response = await apiClient.patch(
        isLogin: true,
        endPoint: 'user/update-mandatory-info',
        request: {
          "father_name": fatherName,
          "husband_name": husbandName,
          "mobile": mobileNo,
          "cnic": cnic,
          "address": address,
          "next_of_kin_name": nextOfKin,
          "next_of_kin_phone": nextOfKinMobile,
          "next_of_kin_cnic": nextOfKincnic,
          "next_of_kin_relation": nextOfKinRelation,
        },
      );
      if (response.status == 'Ok') {
        AppRouter.pushReplacement(context, const HomeScreen());
      } else {
        context.showErrorSnack('${response.message}');
      }
      setBusy(false);
    }
  }
}

enum SelectionType { father, husband }
