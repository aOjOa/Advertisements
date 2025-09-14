// import 'package:advertisements/Wid_main_AdvS/User/fun_data.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class my_profile extends StatefulWidget {
//   my_profile({super.key});

//   @override
//   State<my_profile> createState() => _my_profileState();
// }

// class _my_profileState extends State<my_profile> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   late User _user;

//   late Map<String, dynamic> _userData;

//   @override
//   void initState() {
//     super.initState();
//     _getUserData();
//   }

//   Future<void> _getUserData() async {
//     _user = _auth.currentUser!;
//     DocumentSnapshot snapshot =
//         await _firestore.collection('uaers').doc(_user.uid).get();

//     if (!snapshot.exists && snapshot.data() != null) {
//       setState(() {
//         _userData = snapshot.get('uaers');
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0.0,
//         backgroundColor: Colors.blueGrey.shade200,
//         title: Text(
//           "My Profile",
//           style: TextStyle(color: Colors.black),
//         ),
//         actions: [
//           InkWell(
//             onTap: () {},
//             child: Container(
//               padding: EdgeInsets.only(right: 20.0 / 2),
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.report_gmailerrorred_outlined,
//                     color: Colors.black,
//                   ),
//                   SizedBox(
//                     width: 20.0 / 2,
//                   ),
//                   TextButton(
//                     onPressed: () {
//                       showDialog(
//                           context: context,
//                           builder: (context) {
//                             return AlertDialog(
//                               title: Text("حياكم الله"),
//                               content:
//                                   Text('نحن نحافظ على خصوصية بياناتك لا تقلق'),
//                             );
//                           });
//                     },
//                     child: Text(
//                       "Report",
//                       style: TextStyle(color: Colors.black),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//         ],
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: Icon(
//             Icons.arrow_back_ios,
//             size: 20,
//             color: Colors.black,
//           ),
//         ),
//       ),
//       body: Container(
//         color: Colors.white,
//         child: Column(
//           children: [
//             Container(
//               width: double.infinity,
//               height: 150,
//               decoration: BoxDecoration(
//                 // color: Colors.blueGrey.shade200,
//                 color: Colors.blueGrey.shade200,
//                 borderRadius: BorderRadius.only(
//                   bottomRight: Radius.circular(20 * 2),
//                   bottomLeft: Radius.circular(25 * 2),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircleAvatar(
//                     maxRadius: 50.0,
//                     minRadius: 50.0,
//                     backgroundColor: Colors.blueGrey.shade200,
//                     backgroundImage: AssetImage("aseste/user.png"),
//                   ),
//                   SizedBox(width: 20.0),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         _userData['name'],
//                         style: TextStyle(
//                           fontFamily: 'NotoKufiArabic',
//                           fontSize: 20,
//                         ),
//                       ),
//                       Text(
//                         'نفحه بُن',
//                         style:
//                             Theme.of(context).textTheme.displayMedium!.copyWith(
//                                   fontSize: 20.0,
//                                 ),
//                       )
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: 20.0,
//             ),
//             Column(
//               children: [
//                 My_Conteinr(Tital: 'اسم المحل', value: "نفحة بُن"),
//                 My_Conteinr(Tital: 'العنون', value: "ذمار - خط صنعاء تعز"),
//                 My_Conteinr(Tital: "رقم هاتف المحل", value: "0637929"),
//                 My_Conteinr(Tital: ' رقم الهاتف ', value: " 771445084"),
//                 SizedBox(
//                   height: 40.0,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(
//                     left: 50.0,
//                   ),
//                   child: MaterialButton(
//                     onPressed: () {
//                       showModalBottomSheet(
//                           context: context,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.vertical(
//                               top: Radius.circular(50.0),
//                             ),
//                           ),
//                           builder: (context) => Center(
//                                 child: SingleChildScrollView(
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       My_Conteinr(
//                                           Tital: 'الاسم ',
//                                           value: "معاذعبدالواحد"),
//                                       My_Conteinr(
//                                           Tital: 'اسم المحل',
//                                           value: "نفحة بُن"),
//                                       My_Conteinr(
//                                           Tital: "رقم هاتف المحل",
//                                           value: "0637929"),
//                                       My_Conteinr(
//                                           Tital: ' رقم الهاتف ',
//                                           value: " 771445084"),
//                                       My_Conteinr(
//                                           Tital: ' العنوان ',
//                                           value: " ذمار - خط صنعاء تعز"),
//                                     ],
//                                   ),
//                                 ),
//                               ));
//                     },
//                     // Navigator.push(context,
//                     //     MaterialPageRoute(builder: (context) => mm()))
//                     color: Colors.blueGrey.shade200,
//                     elevation: 0.0,
//                     // shape: RoundedRectangleBorder(
//                     //   borderRadius: BorderRadius.circular(18.0),
//                     // ),
//                     child: Text(
//                       "تعديل البيانات الشخصية",
//                       style: TextStyle(
//                         fontFamily: 'NotoKufiArabic',
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 80.0,
//                 ),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'برمجة وتطوير فريق عمل شركة مبرمج داهيه',
//                       style: TextStyle(
//                         fontSize: 10.0,
//                       ),
//                     ),
//                     Icon(
//                       Icons.adb_rounded,
//                       size: 10.0,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   int hexColor(String color) {
//     String newColor = '0xff' + color;
//     newColor = newColor.replaceAll('#', '');
//     int finalColor = int.parse(newColor);
//     return finalColor;
//   }
// }
