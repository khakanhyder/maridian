// import 'package:flutter/material.dart';
// import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
// import 'package:meridian/models/cricket_model.dart';
// import 'package:meridian/services/api_client.dart';
// import 'package:meridian/widgets/buttons/buttons.dart';

// class CricketData extends StatefulWidget {
//   const CricketData({super.key});

//   @override
//   State<CricketData> createState() => _CricketDataState();
// }

// class _CricketDataState extends State<CricketData> {
//   List<Tournament> tournaments = [];
//   bool isBusy = false;
//   getData() async {
//     APIClient apiClient = APIClient();
//     setState(() {
//       isBusy = true;
//     });
//     try {
//       var data = await apiClient.get<CricketDataModel>(
//         endPoint: 'series',
//         request: {
//           "apikey": "5a16a27d-4fe1-4065-bb6e-0415e5895419",
//           "offset": "0",
//         },
//         fromJson: CricketDataModel.fromJson,
//       );
//       debugPrint('User data: ${data.data}');
//       tournaments = data.data!.tournaments ?? [];
//       setState(() {
//         isBusy = false;
//       });
//     } catch (e) {
//       debugPrint('Error: $e');
//       setState(() {
//         isBusy = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Awais Tournament Data'),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: isBusy
//             ? const CircularProgressIndicator()
//             : tournaments.isEmpty
//             ? const AppLoadingButton(btnLabel: 'Load Data')
//             : ListView.builder(
//                 padding: 16.padAll,
//                 itemCount: tournaments.length,
//                 itemBuilder: (context, index) {
//                   return Card(
//                     child: ListTile(
//                       title: Text(
//                         tournaments[index].name ?? 'No Name',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                       subtitle: Text(
//                         'Start Date: ${tournaments[index].startDate ?? 'No Start Date'}\n'
//                         'End Date: ${tournaments[index].endDate ?? 'No End Date'}\n'
//                         'Matches: ${tournaments[index].matches ?? 0}\n',
//                         // 'Squads: ${tournaments[index].squads ?? 0}',
//                         style: const TextStyle(fontSize: 14),
//                       ),
//                       trailing: Text(
//                         'ODI: ${tournaments[index].odi ?? 0}\nT20: ${tournaments[index].t20 ?? 0}\nTest: ${tournaments[index].test ?? 0}',
//                         style: const TextStyle(fontSize: 16),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           await getData();
//         },
//         child: const Icon(Icons.refresh),
//       ),
//     );
//   }
// }
