import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';
import 'package:meridian/models/profile.dart';
import 'package:meridian/screens/home/home_vu.dart';
import 'package:meridian/services/api_client.dart';
import 'package:meridian/utils/app_router.dart';

class UpdateProfileViewModel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  APIClient apiClient = APIClient();
  XFile? pickedFile;
  String? profileImageUrl;
  Profile? profile;
  BuildContext context;
  String? name;
  String? fatherName;
  String? husbandName;
  String? mobileNo;
  String? email;
  String? cnic;
  String? address;
  String? nextOfKin;
  String? nextOfKinMobile;
  String? nextOfKinCNIC;
  String? relationWithNOK;
  bool isUploading = false;

  UpdateProfileViewModel(this.context, this.profile);

  void saveName(String? value) => name = value?.trim();
  void saveFatherName(String? value) => fatherName = value?.trim();

  void saveHusbandName(String? value) => husbandName = value?.trim();

  void saveEmail(String? value) => email = value?.trim();
  void saveMobileNo(String? value) => mobileNo = value?.trim();

  void saveCnic(String? value) => cnic = value?.trim();
  void saveAddress(String? value) => address = value?.trim();

  void saveNOK(String? value) => nextOfKin = value?.trim();
  void saveNOKMobile(String? value) => nextOfKinMobile = value?.trim();

  void saveNOKCNIC(String? value) => nextOfKinCNIC = value?.trim();
  void saveRelationWithNOK(String? value) => relationWithNOK = value?.trim();

  setUploading(bool usLoading) {
    isUploading = usLoading;
    notifyListeners();
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) return 'Email is required';

    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

    if (!emailRegex.hasMatch(email)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  void onUpdate() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      setBusy(true);

      final response = await apiClient.patch(
        isLogin: true,
        endPoint: 'user/update-profile',
        request: {
          "email": email,
          "mobile": mobileNo,
          "address": address,
          "next_of_kin_name": nextOfKin,
          "next_of_kin_cnic": nextOfKinCNIC,
          "next_of_kin_phone": nextOfKinMobile,
          "next_of_kin_relation": relationWithNOK,
          "profile_image_url": profileImageUrl ?? profile?.profileImageUrl,
        },
      );
      if (response.status == 'Ok') {
        context.showSuccessSnack(
          'Your profile have been successfully updated. A request has been sent to the admin for approval. If any issue is found, you will be notified via email and your profile will be reverted to the previous version.',
        );
        AppRouter.pushAndPopUntilHome(context, const HomeScreen());
      } else {
        context.showErrorSnack('${response.message}');
      }
      setBusy(false);
    }
  }

  Future<void> pickImageAndUpload() async {
    final picker = ImagePicker();

    pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) {
      context.showErrorSnack('No image selected');
      return;
    }
    setUploading(true);

    File imageFile = File(pickedFile!.path);

    final resp = await apiClient.postMultiPart(
      endPoint: 'user/upload-profile-image',
      filePath: imageFile.path,
    );
    if (resp.status == 'Ok') {
      profileImageUrl = resp.data['profile_image_url'];
      context.showSuccessSnack('Image uploaded successfully');
    } else {
      context.showErrorSnack('${resp.message}');
    }
    setUploading(false);
  }
}
