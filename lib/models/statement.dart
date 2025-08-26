class Statement {
  List<StatementEntry>? records;

  Statement({this.records});

  Statement.fromJson(Map<String, dynamic> json) {
    if (json['records'] != null) {
      records = <StatementEntry>[];
      json['records'].forEach((v) {
        records!.add(StatementEntry.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StatementEntry {
  String? month;
  String? amount;

  StatementEntry({this.month, this.amount});

  StatementEntry.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = month;
    data['amount'] = amount;
    return data;
  }
}
