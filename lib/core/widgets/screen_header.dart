// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class ScreenHeader extends StatelessWidget {
//   const ScreenHeader({super.key, required this.title, this.backButton = true});

//   final String title;
//   final bool backButton;


//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//       child: Row(
//         children: [
//           if (backButton)
//             IconButton(onPressed: () {
//               Navigator.pop(context);
//             }, icon: Icon(Icons.arrow_back)),
//         ],
//       ),
//     );
//   }
// }