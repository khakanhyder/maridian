class PaymentHistoryData {
  int? page;
  int? count;
  int? pages;
  List<PaymentHistory>? records;

  PaymentHistoryData({this.page, this.count, this.pages, this.records});

  PaymentHistoryData.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <PaymentHistory>[];
      json['records'].forEach((v) {
        records!.add(PaymentHistory.fromJson(v));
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

class PaymentHistory {
  String? closingRequestId;
  String? userId;
  String? closingId;
  int? requestDate;
  String? closingMonth;
  String? requestType;
  String? status;
  String? closingPayment;
  String? totalAmount;
  String? transferAmount;
  String? rolloverAmount;
  String? withdrawAmount;

  PaymentHistory(
      {this.closingRequestId,
      this.userId,
      this.closingId,
      this.requestDate,
      this.closingMonth,
      this.requestType,
      this.status,
      this.closingPayment,
      this.totalAmount,
      this.transferAmount,
      this.rolloverAmount,
      this.withdrawAmount});

  PaymentHistory.fromJson(Map<String, dynamic> json) {
    closingRequestId = json['closing_request_id'];
    userId = json['user_id'];
    closingId = json['closing_id'];
    requestDate = json['request_date'];
    closingMonth = json['closing_month'];
    requestType = json['request_type'];
    status = json['status'];
    closingPayment = json['closing_payment'];
    totalAmount = json['total_amount'];
    transferAmount = json['transfer_amount'];
    rolloverAmount = json['rollover_amount'];
    withdrawAmount = json['withdraw_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['closing_request_id'] = closingRequestId;
    data['user_id'] = userId;
    data['closing_id'] = closingId;
    data['request_date'] = requestDate;
    data['closing_month'] = closingMonth;
    data['request_type'] = requestType;
    data['status'] = status;
    data['closing_payment'] = closingPayment;
    data['total_amount'] = totalAmount;
    data['transfer_amount'] = transferAmount;
    data['rollover_amount'] = rolloverAmount;
    data['withdraw_amount'] = withdrawAmount;
    return data;
  }
}
