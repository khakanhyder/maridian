class MyUserStats {
  String? accumulatedCapital;
  int? totalUsers;
  String? userCurrentClosing;
  String? userTotalDeposits;
  String? userTotalWithdrawals;
  String? withdrawalRequest;
  bool? isCharges;
  bool? isChargeRequested;
  String? managerCharges;
  //  "is_charges": true,
  //   "manager_charges": "string"
  MyUserStats({
    this.accumulatedCapital,
    this.totalUsers,
    this.userCurrentClosing,
    this.userTotalDeposits,
    this.userTotalWithdrawals,
    this.withdrawalRequest,
    this.isCharges,
    this.isChargeRequested,
    this.managerCharges,
  });

  MyUserStats.fromJson(Map<String, dynamic> json) {
    accumulatedCapital = json['accumulated_capital'];
    totalUsers = json['total_users'];
    userCurrentClosing = json['user_current_closing'];
    userTotalDeposits = json['user_total_deposits'];
    userTotalWithdrawals = json['user_total_withdrawals'];
    withdrawalRequest = json['withdrawal_request'];
    isCharges = json['is_charges'];
    isChargeRequested = json['is_charge_requested'];
    managerCharges = json['manager_charges'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accumulated_capital'] = accumulatedCapital;
    data['total_users'] = totalUsers;
    data['user_current_closing'] = userCurrentClosing;
    data['user_total_deposits'] = userTotalDeposits;
    data['user_total_withdrawals'] = userTotalWithdrawals;
    data['withdrawal_request'] = withdrawalRequest;
    data['is_charges'] = isCharges;
    data['is_charge_requested'] = isChargeRequested;
    data['manager_charges'] = managerCharges;
    return data;
  }
}
