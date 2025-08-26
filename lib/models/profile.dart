class ProfileData {
  int? page;
  int? count;
  int? pages;
  List<Profile>? records;
  String? accumulatedCapital;

  ProfileData(
      {this.page,
      this.count,
      this.pages,
      this.records,
      this.accumulatedCapital});

  ProfileData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <Profile>[];
      json['records'].forEach((v) {
        records!.add(Profile.fromJson(v));
      });
    }
    accumulatedCapital = json['accumulated_capital'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['count'] = count;
    data['pages'] = pages;
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    data['accumulated_capital'] = accumulatedCapital;
    return data;
  }
}

class Profile {
  String? bankAccountTitle;
  String? bankAccountNumber;
  String? bankIbanNumber;
  String? bankName;
  String? bankAccountOwnership;
  String? userId;
  String? firstDeposit;
  String? currentBalance;
  String? profileImageUrl;
  String? name;
  String? fatherName;
  String? husbandName;
  String? mobile;
  String? email;
  String? cnic;
  int? enrollmentDate;
  int? businessWorkingDate;
  String? address;
  String? userManagerId;
  String? subUserManagerId;
  String? referralRelationship;
  String? referralId;
  String? nextOfKinName;
  String? nextOfKinCnic;
  String? nextOfKinPhone;
  String? nextOfKinRelation;
  String? role;
  String? username;
  bool? isActive;
  bool? isRolloverActive;
  String? profileImageCompleteUrl;
  bool? canManage;
  String? managerUsername;
  String? managerName;
  bool? canSubManage;
  String? subManagerUsername;
  String? subManagerName;
  String? referralUsername;
  String? referralName;

  Profile(
      {this.bankAccountTitle,
      this.bankAccountNumber,
      this.bankIbanNumber,
      this.bankName,
      this.bankAccountOwnership,
      this.userId,
      this.firstDeposit,
      this.currentBalance,
      this.profileImageUrl,
      this.name,
      this.fatherName,
      this.husbandName,
      this.mobile,
      this.email,
      this.cnic,
      this.enrollmentDate,
      this.businessWorkingDate,
      this.address,
      this.userManagerId,
      this.subUserManagerId,
      this.referralRelationship,
      this.referralId,
      this.nextOfKinName,
      this.nextOfKinCnic,
      this.nextOfKinPhone,
      this.nextOfKinRelation,
      this.role,
      this.username,
      this.isActive,
      this.isRolloverActive,
      this.profileImageCompleteUrl,
      this.canManage,
      this.managerUsername,
      this.managerName,
      this.canSubManage,
      this.subManagerUsername,
      this.subManagerName,
      this.referralUsername,
      this.referralName});

  Profile.fromJson(Map<String, dynamic> json) {
    bankAccountTitle = json['bank_account_title'];
    bankAccountNumber = json['bank_account_number'];
    bankIbanNumber = json['bank_iban_number'];
    bankName = json['bank_name'];
    bankAccountOwnership = json['bank_account_ownership'];
    userId = json['user_id'];
    firstDeposit = json['first_deposit'];
    currentBalance = json['current_balance'];
    profileImageUrl = json['profile_image_url'];
    name = json['name'];
    fatherName = json['father_name'];
    husbandName = json['husband_name'];
    mobile = json['mobile'];
    email = json['email'];
    cnic = json['cnic'];
    enrollmentDate = json['enrollment_date'];
    businessWorkingDate = json['business_working_date'];
    address = json['address'];
    userManagerId = json['user_manager_id'];
    subUserManagerId = json['sub_user_manager_id'];
    referralRelationship = json['referral_relationship'];
    referralId = json['referral_id'];
    nextOfKinName = json['next_of_kin_name'];
    nextOfKinCnic = json['next_of_kin_cnic'];
    nextOfKinPhone = json['next_of_kin_phone'];
    nextOfKinRelation = json['next_of_kin_relation'];
    role = json['role'];
    username = json['username'];
    isActive = json['is_active'];
    isRolloverActive = json['is_rollover_active'];
    profileImageCompleteUrl = json['profile_image_complete_url'];
    canManage = json['can_manage'];
    managerUsername = json['manager_username'];
    managerName = json['manager_name'];
    canSubManage = json['can_sub_manage'];
    subManagerUsername = json['sub_manager_username'];
    subManagerName = json['sub_manager_name'];
    referralUsername = json['referral_username'];
    referralName = json['referral_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bank_account_title'] = bankAccountTitle;
    data['bank_account_number'] = bankAccountNumber;
    data['bank_iban_number'] = bankIbanNumber;
    data['bank_name'] = bankName;
    data['bank_account_ownership'] = bankAccountOwnership;
    data['user_id'] = userId;
    data['first_deposit'] = firstDeposit;
    data['current_balance'] = currentBalance;
    data['profile_image_url'] = profileImageUrl;
    data['name'] = name;
    data['father_name'] = fatherName;
    data['husband_name'] = husbandName;
    data['mobile'] = mobile;
    data['email'] = email;
    data['cnic'] = cnic;
    data['enrollment_date'] = enrollmentDate;
    data['business_working_date'] = businessWorkingDate;
    data['address'] = address;
    data['user_manager_id'] = userManagerId;
    data['sub_user_manager_id'] = subUserManagerId;
    data['referral_relationship'] = referralRelationship;
    data['referral_id'] = referralId;
    data['next_of_kin_name'] = nextOfKinName;
    data['next_of_kin_cnic'] = nextOfKinCnic;
    data['next_of_kin_phone'] = nextOfKinPhone;
    data['next_of_kin_relation'] = nextOfKinRelation;
    data['role'] = role;
    data['username'] = username;
    data['is_active'] = isActive;
    data['is_rollover_active'] = isRolloverActive;
    data['profile_image_complete_url'] = profileImageCompleteUrl;
    data['can_manage'] = canManage;
    data['manager_username'] = managerUsername;
    data['manager_name'] = managerName;
    data['can_sub_manage'] = canSubManage;
    data['sub_manager_username'] = subManagerUsername;
    data['sub_manager_name'] = subManagerName;
    data['referral_username'] = referralUsername;
    data['referral_name'] = referralName;
    return data;
  }
}
