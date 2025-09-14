// import 'dart:async';

// import 'package:aaddvvs/screen/advs.dart';
// import 'package:flutter/material.dart';

// // ignore: camel_case_types
// class start extends StatefulWidget {
//   @override
//   State<start> createState() => _startState();
// }

// // ignore: camel_case_types
// class _startState extends State<start> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(const Duration(seconds: 3), () {
//       Navigator.of(context)
//           .pushReplacement(MaterialPageRoute(builder: (_) => advs()));
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 255, 226, 121),
//       body: ScrollNotificationObserver(
//         child: SafeArea(
//           child: ListView(
//             children: [
//               Container(
//                 width: double.infinity,
//                 height: MediaQuery.of(context).size.height,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       height: 500,
//                       //height: MediaQuery.of(context).size.height / 1,
//                       // decoration: const BoxDecoration(
//                       //   image: DecorationImage(
//                       //     image: AssetImage("aseste/AdvS-logos_black.png"),
//                       //   ),
//                       // ),
//                     ),
//                     const CircularProgressIndicator(
//                       valueColor: AlwaysStoppedAnimation(
//                           Color.fromARGB(255, 0, 4, 228)),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
