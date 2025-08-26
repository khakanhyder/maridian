class ReceivedPoints {
  String? userId;
  String? totalReceived;
  String? withdrawCapital;
  String? transfer;
  String? rollover;
  String? fAndF;

  ReceivedPoints(
      {this.userId,
      this.totalReceived,
      this.withdrawCapital,
      this.transfer,
      this.rollover,
      this.fAndF});

  ReceivedPoints.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    totalReceived = json['total_received'];
    withdrawCapital = json['withdraw_capital'];
    transfer = json['transfer'];
    rollover = json['rollover'];
    fAndF = json['f_and_f'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['total_received'] = totalReceived;
    data['withdraw_capital'] = withdrawCapital;
    data['transfer'] = transfer;
    data['rollover'] = rollover;
    data['f_and_f'] = fAndF;
    return data;
  }
}
