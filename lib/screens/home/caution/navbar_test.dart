// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MaterialApp(
//     home: BottomSheetLoadingDemo(),
//   ));
// }

// class BottomSheetLoadingDemo extends StatelessWidget {
//   const BottomSheetLoadingDemo({super.key});

//   Future<void> _handleSubmit(
//       BuildContext context, VoidCallback stopLoading) async {
//     // Simulate async task (e.g., API call)
//     await Future.delayed(const Duration(seconds: 3));

//     // Stop loading after task is done
//     stopLoading();

//     // Optional: Close the bottom sheet
//     // Navigator.of(context).pop();
//   }

//   void _showBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (_) => LoadingBottomSheet(
//         onSubmit: (stopLoading) => _handleSubmit(context, stopLoading),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Pass Logic to Bottom Sheet')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () => _showBottomSheet(context),
//           child: const Text('Open Bottom Sheet'),
//         ),
//       ),
//     );
//   }
// }

// class LoadingBottomSheet extends StatefulWidget {
//   final Function(VoidCallback stopLoading) onSubmit;

//   const LoadingBottomSheet({super.key, required this.onSubmit});

//   @override
//   State<LoadingBottomSheet> createState() => _LoadingBottomSheetState();
// }

// class _LoadingBottomSheetState extends State<LoadingBottomSheet> {
//   bool _isLoading = false;

//   void _startLoading() {
//     setState(() {
//       _isLoading = true;
//     });

//     // Call the external submit logic
//     widget.onSubmit(() {
//       // This stopLoading callback is passed to the parent
//       setState(() {
//         _isLoading = false;
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         height: 200,
//         child: Center(
//           child: _isLoading
//               ? const Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(),
//                     SizedBox(height: 16),
//                     Text("Loading..."),
//                   ],
//                 )
//               : ElevatedButton(
//                   onPressed: _startLoading,
//                   child: const Text('Submit'),
//                 ),
//         ),
//       ),
//     );
//   }
// }
