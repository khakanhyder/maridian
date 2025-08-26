class MySubManagerStats {
  String? totalCapital;
  int? totalUsers;
  int? totalManagers;
  String? totalDeposits;
  String? totalWithdrawals;

  MySubManagerStats({
    this.totalCapital,
    this.totalUsers,
    this.totalManagers,
    this.totalDeposits,
    this.totalWithdrawals,
  });

  MySubManagerStats.fromJson(Map<String, dynamic> json) {
    totalCapital = json['total_capital'];
    totalManagers = json['total_managers'];
    totalUsers = json['total_users'];
    totalDeposits = json['total_deposits'];
    totalWithdrawals = json['total_withdrawals'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_capital'] = totalCapital;
    data['total_users'] = totalUsers;
    data['total_managers'] = totalManagers;
    data['total_deposits'] = totalDeposits;
    data['total_withdrawals'] = totalWithdrawals;
    return data;
  }
}
