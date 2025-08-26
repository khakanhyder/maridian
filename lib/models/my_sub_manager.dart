class MySubManagerData {
  int? page;
  int? count;
  int? pages;
  List<MySubManager>? records;

  MySubManagerData({this.page, this.count, this.pages, this.records});

  MySubManagerData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <MySubManager>[];
      json['records'].forEach((v) {
        records!.add(MySubManager.fromJson(v));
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

class MySubManager {
  String? userId;
  String? username;
  String? name;
  bool showActions = false;
  int? enrollmentDate;
  String? currentBalance;
  int? totalUsers;
  String? totalWithdrawals;
  String? totalClosing;

  MySubManager(
      {this.userId,
      this.username,
      this.name,
      this.enrollmentDate,
      this.currentBalance,
      this.totalUsers,
      this.totalWithdrawals,
      this.totalClosing});

  MySubManager.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    username = json['username'];
    name = json['name'];
    enrollmentDate = json['enrollment_date'];
    currentBalance = json['current_balance'];
    totalUsers = json['total_users'];
    totalWithdrawals = json['total_withdrawals'];
    totalClosing = json['total_closing'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['username'] = username;
    data['name'] = name;
    data['enrollment_date'] = enrollmentDate;
    data['current_balance'] = currentBalance;
    data['total_users'] = totalUsers;
    data['total_withdrawals'] = totalWithdrawals;
    data['total_closing'] = totalClosing;
    return data;
  }
}
