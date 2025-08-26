class MyUserList {
  int? page;
  int? count;
  int? pages;
  List<MyUser>? records;

  MyUserList({this.page, this.count, this.pages, this.records});

  MyUserList.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <MyUser>[];
      json['records'].forEach((v) {
        records!.add(MyUser.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['count'] = count;
    data['pages'] = pages;
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MyUser {
  String? userId;
  String? username;
  String? name;
  int? enrollmentDate;
  bool showActions = false;
  String? currentBalance;
  String? referralId;
  String? referralRelationship;
  String? referralUsername;
  String? referralName;
  String? referralMobile;
  bool? referralIsWhatsapp;
  String? referralAddress;
  String? referralEmail;
  int? referralEnrollmentDate;

  MyUser(
      {this.userId,
      this.username,
      this.name,
      this.enrollmentDate,
      this.currentBalance,
      this.referralId,
      this.referralRelationship,
      this.referralUsername,
      this.referralName,
      this.referralMobile,
      this.referralIsWhatsapp,
      this.referralAddress,
      this.referralEmail,
      this.referralEnrollmentDate});

  MyUser.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    username = json['username'];
    name = json['name'];
    enrollmentDate = json['enrollment_date'];
    currentBalance = json['current_balance'];
    referralId = json['referral_id'];
    referralRelationship = json['referral_relationship'];
    referralUsername = json['referral_username'];
    referralName = json['referral_name'];
    referralMobile = json['referral_mobile'];
    referralIsWhatsapp = json['referral_is_whatsapp'];
    referralAddress = json['referral_address'];
    referralEmail = json['referral_email'];
    referralEnrollmentDate = json['referral_enrollment_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['username'] = username;
    data['name'] = name;
    data['enrollment_date'] = enrollmentDate;
    data['current_balance'] = currentBalance;
    data['referral_id'] = referralId;
    data['referral_relationship'] = referralRelationship;
    data['referral_username'] = referralUsername;
    data['referral_name'] = referralName;
    data['referral_mobile'] = referralMobile;
    data['referral_is_whatsapp'] = referralIsWhatsapp;
    data['referral_address'] = referralAddress;
    data['referral_email'] = referralEmail;
    data['referral_enrollment_date'] = referralEnrollmentDate;
    return data;
  }
}
