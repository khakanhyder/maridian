class CustomerDashboard {
  String? capital;
  String? closingPayment;
  String? lastDeposit;
  int? lastDepositDate;
  int? closingDate;
  num? businessRatio;
  String? profitRatio;
  bool? isClosing;
  bool? isWithdrawAllowed;
  bool? isClosingRequested;
  bool? isWithdrawRequested;
  String? profileImageCompleteUrl;
  String? username;
  String? name;
  int? enrollmentDate;
  String? email;
  String? mobile;
  String? address;
  String? rollover;
  String? transfer;
  String? totalReceived;
  bool? autoRollover;
  int? autoRolloverOn;
  int? autoRolloverClosing;
  int? autoRolloverRemainingClosing;

  CustomerDashboard({
    this.capital,
    this.closingPayment,
    this.lastDeposit,
    this.lastDepositDate,
    this.closingDate,
    this.businessRatio,
    this.profitRatio,
    this.isClosing,
    this.isWithdrawAllowed,
    this.isClosingRequested,
    this.isWithdrawRequested,
    this.profileImageCompleteUrl,
    this.username,
    this.name,
    this.enrollmentDate,
    this.email,
    this.mobile,
    this.address,
    this.rollover,
    this.transfer,
    this.totalReceived,
    this.autoRollover,
    this.autoRolloverOn,
    this.autoRolloverClosing,
    this.autoRolloverRemainingClosing,
  });

  CustomerDashboard.fromJson(Map<String, dynamic> json) {
    capital = json['capital'];
    closingPayment = json['closing_payment'];
    lastDeposit = json['last_deposit'];
    lastDepositDate = json['last_deposit_date'];
    closingDate = json['closing_date'];
    businessRatio = json['business_ratio'];
    profitRatio = json['profit_ratio'];
    isClosing = json['is_closing'];
    isWithdrawAllowed = json['is_withdraw_allowed'];
    isClosingRequested = json['is_closing_requested'];
    isWithdrawRequested = json['is_withdraw_requested'];
    profileImageCompleteUrl = json['profile_image_complete_url'];
    username = json['username'];
    name = json['name'];
    enrollmentDate = json['enrollment_date'];
    email = json['email'];
    mobile = json['mobile'];
    address = json['address'];
    rollover = json['rollover'];
    transfer = json['transfer'];
    totalReceived = json['total_received'];
    autoRollover = json['auto_rollover'];
    autoRolloverOn = json['auto_rollover_on'];
    autoRolloverClosing = json['auto_rollover_closing'];
    autoRolloverRemainingClosing = json['auto_rollover_remaining_closing'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['capital'] = capital;
    data['closing_payment'] = closingPayment;
    data['last_deposit'] = lastDeposit;
    data['last_deposit_date'] = lastDepositDate;
    data['closing_date'] = closingDate;
    data['business_ratio'] = businessRatio;
    data['profit_ratio'] = profitRatio;
    data['is_closing'] = isClosing;
    data['is_withdraw_allowed'] = isWithdrawAllowed;
    data['is_closing_requested'] = isClosingRequested;
    data['is_withdraw_requested'] = isWithdrawRequested;
    data['profile_image_complete_url'] = profileImageCompleteUrl;
    data['username'] = username;
    data['name'] = name;
    data['enrollment_date'] = enrollmentDate;
    data['email'] = email;
    data['mobile'] = mobile;
    data['address'] = address;
    data['rollover'] = rollover;
    data['transfer'] = transfer;
    data['total_received'] = totalReceived;
    data['auto_rollover'] = autoRollover;
    data['auto_rollover_on'] = autoRolloverOn;
    data['auto_rollover_closing'] = autoRolloverClosing;
    data['auto_rollover_remaining_closing'] = autoRolloverRemainingClosing;
    return data;
  }
}
