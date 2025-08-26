class WithdrawRequestList {
  int? page;
  int? count;
  int? pages;
  List<WithdrawRequest>? records;

  WithdrawRequestList({this.page, this.count, this.pages, this.records});

  WithdrawRequestList.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    count = json['count'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <WithdrawRequest>[];
      json['records'].forEach((v) {
        records!.add(WithdrawRequest.fromJson(v));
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

class WithdrawRequest {
  String? closingRequestId;
  int? requestDate;
  String? userId;
  String? username;
  String? name;
  String? currentBalance;
  String? userStatus;
  String? profileImageCompleteUrl;
  String? closingId;
  int? closingDate;
  String? status;
  String? requestType;
  String? transferAmount;
  String? rolloverAmount;
  String? withdrawalAmount;
  String? selfTransferBy;

  WithdrawRequest(
      {this.closingRequestId,
      this.requestDate,
      this.userId,
      this.username,
      this.name,
      this.currentBalance,
      this.userStatus,
      this.profileImageCompleteUrl,
      this.closingId,
      this.closingDate,
      this.status,
      this.requestType,
      this.transferAmount,
      this.rolloverAmount,
      this.withdrawalAmount,
      this.selfTransferBy});

  WithdrawRequest.fromJson(Map<String, dynamic> json) {
    closingRequestId = json['closing_request_id'];
    requestDate = json['request_date'];
    userId = json['user_id'];
    username = json['username'];
    name = json['name'];
    currentBalance = json['current_balance'];
    userStatus = json['user_status'];
    profileImageCompleteUrl = json['profile_image_complete_url'];
    closingId = json['closing_id'];
    closingDate = json['closing_date'];
    status = json['status'];
    requestType = json['request_type'];
    transferAmount = json['transfer_amount'];
    rolloverAmount = json['rollover_amount'];
    withdrawalAmount = json['withdrawal_amount'];
    selfTransferBy = json['self_transfer_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['closing_request_id'] = closingRequestId;
    data['request_date'] = requestDate;
    data['user_id'] = userId;
    data['username'] = username;
    data['name'] = name;
    data['current_balance'] = currentBalance;
    data['user_status'] = userStatus;
    data['profile_image_complete_url'] = profileImageCompleteUrl;
    data['closing_id'] = closingId;
    data['closing_date'] = closingDate;
    data['status'] = status;
    data['request_type'] = requestType;
    data['transfer_amount'] = transferAmount;
    data['rollover_amount'] = rolloverAmount;
    data['withdrawal_amount'] = withdrawalAmount;
    data['self_transfer_by'] = selfTransferBy;
    return data;
  }
}
