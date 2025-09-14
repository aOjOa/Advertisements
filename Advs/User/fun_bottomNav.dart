// // ignore_for_file: depend_on_referenced_packages, non_constant_identifier_names
// import 'package:aaddvvs/Advs/data_User.dart';
// import 'package:aaddvvs/Advs/advs.dart';
// import 'package:aaddvvs/Advs/wid_search.dart';
// import 'package:aaddvvs/wid_Add/Add.dart';
// import 'package:aaddvvs/widget_login/start_login.dart';
// import 'package:auth/auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// User? user = FirebaseAuth.instance.currentUser;

// Container fun_bottomNav(BuildContext context) {
//   return Container(
//     width: MediaQuery.of(context).size.width * 10 / 70,
//     height: MediaQuery.of(context).size.width * 10 / 70,
//     // padding: EdgeInsets.only(top: 3, bottom: 3),
//     decoration: BoxDecoration(
//       color: Color.fromARGB(108, 255, 226, 121),
//       borderRadius: BorderRadius.circular(5),
//     ),
//     child: GNav(
//       // backgroundColor: Color.fromARGB(255, 255, 202, 9),
//       //hoverColor: Color.fromARGB(255, 255, 202, 9),
//       activeColor: const Color.fromARGB(225, 0, 0, 0),
//       rippleColor: const Color.fromARGB(255, 255, 255, 255),
//       color: const Color.fromARGB(160, 0, 0, 0),
//       tabBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
//       padding: const EdgeInsets.all(15),
//       tabs: [
//         GButton(
//           icon: Icons.home,
//           text: "Home",
//           iconSize: 30,
//           onPressed: () {
//             Navigator.push(
//                 context, MaterialPageRoute(builder: (context) => const advs()));
//           },
//         ),
//         GButton(
//           icon: Icons.search,
//           text: "Search",
//           iconSize: 30,
//           onPressed: () {
//             showSearch(context: context, delegate: ccccccc());
//           },
//         ),
//         GButton(
//             icon: Icons.add,
//             text: "Add",
//             iconSize: 30,
//             onPressed: () {
//               // if (user != null) {
//               //   FirebaseFirestore.instance
//               //       .collection("users")
//               //       .doc()
//               //       .get()
//               //       .then((DocumentSnapshot snaphot) {
//               //     if (snaphot.exists) {
//               //       bool ispre = snaphot.get('NameShop') ?? false;
//               //       if (ispre) {
//               //         Navigator.of(context).push(
//               //             MaterialPageRoute(builder: (context) => addcostm()));
//               //       } else {
//               //         ScaffoldMessenger.of(context).showSnackBar(
//               //             const SnackBar(content: Text('انت لست مضيف')));
//               //       }
//               //     }
//               showModalBottomSheet(
//                   isScrollControlled: true,
//                   context: context,
//                   shape: const RoundedRectangleBorder(
//                       borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(100),
//                           topRight: Radius.circular(20))),
//                   builder: (context) => addcostm());

//               // Navigator.of(context)
//               //     .push(MaterialPageRoute(builder: (context) => addcostm()));
//             }),
//         GButton(
//           icon: Icons.person,
//           text: "Person",
//           iconSize: 30,
//           onPressed: () {
//             user != null
//                 ? Navigator.of(context)
//                     .push(MaterialPageRoute(builder: (conctnt) => userdata()))
//                 : showModalBottomSheet(
//                     context: context,
//                     shape: const RoundedRectangleBorder(
//                         borderRadius: BorderRadius.only(
//                             topLeft: Radius.circular(20),
//                             topRight: Radius.circular(20))),
//                     builder: (context) => SizedBox(
//                           width: double.infinity,
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(
//                                 child: Text('انت لست '),
//                               ),
//                               MaterialButton(
//                                   minWidth: double.infinity,
//                                   shape: const BorderDirectional(
//                                     start: BorderSide(color: Colors.black),
//                                     bottom: BorderSide(color: Colors.black),
//                                     top: BorderSide(color: Colors.black),
//                                     end: BorderSide(color: Colors.black),
//                                   ),
//                                   color:
//                                       const Color.fromARGB(255, 255, 227, 144),
//                                   onPressed: () {
//                                     Navigator.of(context).push(
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 const Login()));
//                                   },
//                                   child: const Text(
//                                     '  قم بتسجيل الدخول وأحصل على المميزات الأخرى      ',
//                                     style:
//                                         TextStyle(fontWeight: FontWeight.bold),
//                                   )),

//                               // ElevatedButton.icon(

//                               //     onPressed: () => Navigator.pop(context),
//                               //     icon: const Icon(Icons.close),
//                               //     label: const Text(''))
//                             ],
//                           ),
//                         ));
//           },
//         ),
//       ],
//     ),
//   );
// }
