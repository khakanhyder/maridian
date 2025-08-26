class UserProfile {
  String? userId;
  String? role;
  String? portal;
  String? username;
  String? name;
  String? email;
  bool? isActive;
  String? profileImageUrl;
  int? closingDate;
  bool? mandatoryInfo;
  bool? isManager;
  bool? canManage;
  bool? isSubManager;
  bool? canSubManage;

  UserProfile(
      {this.userId,
      this.role,
      this.portal,
      this.username,
      this.name,
      this.email,
      this.isActive,
      this.profileImageUrl,
      this.closingDate,
      this.mandatoryInfo,
      this.isManager,
      this.canManage,
      this.isSubManager,
      this.canSubManage});

  UserProfile.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    role = json['role'];
    portal = json['portal'];
    username = json['username'];
    name = json['name'];
    email = json['email'];
    isActive = json['is_active'];
    profileImageUrl = json['profile_image_url'];
    closingDate = json['closing_date'];
    mandatoryInfo = json['mandatory_info'];
    isManager = json['is_manager'];
    canManage = json['can_manage'];
    isSubManager = json['is_sub_manager'];
    canSubManage = json['can_sub_manage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['role'] = role;
    data['portal'] = portal;
    data['username'] = username;
    data['name'] = name;
    data['email'] = email;
    data['is_active'] = isActive;
    data['profile_image_url'] = profileImageUrl;
    data['closing_date'] = closingDate;
    data['mandatory_info'] = mandatoryInfo;
    data['is_manager'] = isManager;
    data['can_manage'] = canManage;
    data['is_sub_manager'] = isSubManager;
    data['can_sub_manage'] = canSubManage;
    return data;
  }
}
