// class CricketDataModel {
//   String? apikey;
//   List<Tournament>? tournaments;
//   String? status;
//   Info? info;

//   CricketDataModel({this.apikey, this.tournaments, this.status, this.info});

//   CricketDataModel.fromJson(Map<String, dynamic> json) {
//     apikey = json['apikey'];
//     if (json['data'] != null) {
//       tournaments = <Tournament>[];
//       json['data'].forEach((v) {
//         tournaments!.add(Tournament.fromJson(v));
//       });
//     }
//     status = json['status'];
//     info = json['info'] != null ? Info.fromJson(json['info']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['apikey'] = apikey;
//     if (tournaments != null) {
//       data['data'] = tournaments!.map((v) => v.toJson()).toList();
//     }
//     data['status'] = status;
//     if (info != null) {
//       data['info'] = info!.toJson();
//     }
//     return data;
//   }
// }

// class Tournament {
//   String? id;
//   String? name;
//   String? startDate;
//   String? endDate;
//   int? odi;
//   int? t20;
//   int? test;
//   int? squads;
//   int? matches;

//   Tournament(
//       {this.id,
//       this.name,
//       this.startDate,
//       this.endDate,
//       this.odi,
//       this.t20,
//       this.test,
//       this.squads,
//       this.matches});

//   Tournament.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     startDate = json['startDate'];
//     endDate = json['endDate'];
//     odi = json['odi'];
//     t20 = json['t20'];
//     test = json['test'];
//     squads = json['squads'];
//     matches = json['matches'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     data['startDate'] = startDate;
//     data['endDate'] = endDate;
//     data['odi'] = odi;
//     data['t20'] = t20;
//     data['test'] = test;
//     data['squads'] = squads;
//     data['matches'] = matches;
//     return data;
//   }
// }

// class Info {
//   int? hitsToday;
//   int? hitsUsed;
//   int? hitsLimit;
//   int? credits;
//   int? server;
//   int? offsetRows;
//   int? totalRows;
//   double? queryTime;
//   int? s;
//   int? cache;

//   Info(
//       {this.hitsToday,
//       this.hitsUsed,
//       this.hitsLimit,
//       this.credits,
//       this.server,
//       this.offsetRows,
//       this.totalRows,
//       this.queryTime,
//       this.s,
//       this.cache});

//   Info.fromJson(Map<String, dynamic> json) {
//     hitsToday = json['hitsToday'];
//     hitsUsed = json['hitsUsed'];
//     hitsLimit = json['hitsLimit'];
//     credits = json['credits'];
//     server = json['server'];
//     offsetRows = json['offsetRows'];
//     totalRows = json['totalRows'];
//     queryTime = json['queryTime'];
//     s = json['s'];
//     cache = json['cache'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['hitsToday'] = hitsToday;
//     data['hitsUsed'] = hitsUsed;
//     data['hitsLimit'] = hitsLimit;
//     data['credits'] = credits;
//     data['server'] = server;
//     data['offsetRows'] = offsetRows;
//     data['totalRows'] = totalRows;
//     data['queryTime'] = queryTime;
//     data['s'] = s;
//     data['cache'] = cache;
//     return data;
//   }
// }
