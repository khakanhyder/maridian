import 'package:flutter/material.dart';
import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meridian/constants/app_colors.dart';

class DashboardItem extends StatelessWidget {
  final String icon;
  final String label;
  final void Function()? onTap;
  final bool isHighlighted;
  const DashboardItem({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: (context.kWidth > 400 ? 24 : 20).padAll,
            decoration: BoxDecoration(
              color: isHighlighted ? AppColors.primaryColor : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                boxShadow(0, 1),
                boxShadow(1, 0),
                boxShadow(1, 1),
                boxShadow(0, 0),
              ],
            ),
            child: SvgPicture.asset(
              'assets/home/$icon.svg',
              fit: BoxFit.scaleDown,
              color: isHighlighted ? Colors.white : AppColors.secondaryColor,
              height: 24,
            ),
          ),
        ),
        8.spaceY,
        Text(label, style: context.style14W600, textAlign: TextAlign.center),
      ],
    );
  }

  BoxShadow boxShadow(double dx, double dy) {
    return BoxShadow(
      color: const Color(0xffF5F5F5),
      blurRadius: 4,
      offset: Offset(dx, dy),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_extensions_pack/flutter_extensions_pack.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:meridian/constants/app_colors.dart';

// class DashboardItem extends StatefulWidget {
//   final String icon;
//   final String label;
//   final void Function()? onTap;
//   final bool isHighlighted;

//   const DashboardItem({
//     super.key,
//     required this.icon,
//     required this.label,
//     this.onTap,
//     this.isHighlighted = false,
//   });

//   @override
//   State<DashboardItem> createState() => _DashboardItemState();
// }

// class _DashboardItemState extends State<DashboardItem>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _tiltAnimation;

//   @override
//   void initState() {
//     super.initState();

//     // Initialize the animation controller
//     _controller = AnimationController(
//       vsync: this,
//       duration:
//           const Duration(milliseconds: 1000), // Duration for one tilt cycle
//     );

//     // Define the tilt animation
//     _tiltAnimation = Tween<double>(begin: -0.1, end: 0.1).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );

//     // Start the continuous animation loop
//     _controller.repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         GestureDetector(
//           onTap: widget.onTap,
//           child: AnimatedBuilder(
//             animation: _tiltAnimation,
//             builder: (context, child) {
//               return Transform(
//                 transform: Matrix4.rotationZ(_tiltAnimation.value),
//                 alignment: Alignment.center,
//                 child: Container(
//                   padding: (context.kWidth > 400 ? 24 : 20).padAll,
//                   decoration: BoxDecoration(
//                     color: widget.isHighlighted
//                         ? AppColors.primaryColor
//                         : Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       boxShadow(0, 1),
//                       boxShadow(1, 0),
//                       boxShadow(1, 1),
//                       boxShadow(0, 0),
//                     ],
//                   ),
//                   child: SvgPicture.asset(
//                     'assets/home/${widget.icon}.svg',
//                     fit: BoxFit.scaleDown,
//                     color: widget.isHighlighted
//                         ? Colors.white
//                         : AppColors.secondaryColor,
//                     height: 24,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//         8.spaceY,
//         Text(
//           widget.label,
//           style: context.style14W600,
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   BoxShadow boxShadow(double dx, double dy) {
//     return BoxShadow(
//       color: const Color(0xffF5F5F5),
//       blurRadius: 4,
//       offset: Offset(dx, dy),
//     );
//   }
// }

