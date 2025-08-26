class LastDepositData {
  int? page;
  int? count;
  int? pages;
  List<LastDeposit>? records;

  LastDepositData({this.page, this.count, this.pages, this.records});

  LastDepositData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <LastDeposit>[];
      json['records'].forEach((v) {
        records!.add(LastDeposit.fromJson(v));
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

class LastDeposit {
  String? capitalHistoryId;
  String? userId;
  int? transactionDate;
  String? transactionType;
  String? creditAmount;
  String? debitAmount;
  String? closingBalance;
  String? capitalAction;

  LastDeposit({
    this.capitalHistoryId,
    this.userId,
    this.transactionDate,
    this.transactionType,
    this.creditAmount,
    this.debitAmount,
    this.closingBalance,
    this.capitalAction,
  });

  LastDeposit.fromJson(Map<String, dynamic> json) {
    capitalHistoryId = json['capital_history_id'];
    userId = json['user_id'];
    transactionDate = json['transaction_date'];
    transactionType = json['transaction_type'];
    creditAmount = json['credit_amount'];
    debitAmount = json['debit_amount'];
    closingBalance = json['closing_balance'];
    capitalAction = json['capital_action'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['capital_history_id'] = capitalHistoryId;
    data['user_id'] = userId;
    data['transaction_date'] = transactionDate;
    data['transaction_type'] = transactionType;
    data['credit_amount'] = creditAmount;
    data['debit_amount'] = debitAmount;
    data['closing_balance'] = closingBalance;
    data['capital_action'] = capitalAction;
    return data;
  }
}
