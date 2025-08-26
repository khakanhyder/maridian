class CapitalHistoryData {
  int? page;
  int? count;
  int? pages;
  List<CapitalHistory>? records;

  CapitalHistoryData({this.page, this.count, this.pages, this.records});

  CapitalHistoryData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <CapitalHistory>[];
      json['records'].forEach((v) {
        records!.add(CapitalHistory.fromJson(v));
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

class CapitalHistory {
  String? capitalHistoryId;
  String? userId;
  int? transactionDate;
  String? creditAmount;
  String? transactionType;
  String? debitAmount;
  String? closingBalance;
  String? capitalAction;

  CapitalHistory(
      {this.capitalHistoryId,
      this.userId,
      this.transactionDate,
      this.creditAmount,
      this.transactionType,
      this.debitAmount,
      this.closingBalance,
      this.capitalAction});

  CapitalHistory.fromJson(Map<String, dynamic> json) {
    capitalHistoryId = json['capital_history_id'];
    userId = json['user_id'];
    transactionDate = json['transaction_date'];
    creditAmount = json['credit_amount'];
    transactionType = json['transaction_type'];
    debitAmount = json['debit_amount'];
    closingBalance = json['closing_balance'];
    capitalAction = json['capital_action'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['capital_history_id'] = capitalHistoryId;
    data['user_id'] = userId;
    data['transaction_date'] = transactionDate;
    data['credit_amount'] = creditAmount;
    data['transaction_type'] = transactionType;
    data['debit_amount'] = debitAmount;
    data['closing_balance'] = closingBalance;
    data['capital_action'] = capitalAction;
    return data;
  }
}
