// // ignore_for_file: depend_on_referenced_packages, camel_case_types, sized_box_for_whitespace, deprecated_member_use
// import 'package:aaddvvs/Block_firebase/cubet/cuobet.dart';
// import 'package:aaddvvs/screen/start_login.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:auth/auth.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// // ignore: must_be_immutable
// class userdata extends StatelessWidget {

// User? user = FirebaseAuth.instance.currentUser;
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   userdata({super.key});

//   @override
//   Widget build(BuildContext context) {

//     return Directionality(
//         textDirection: TextDirection.rtl,
//         child: BlocProvider(
//           create: (context) => AppCubit(),
          
//           child: Scaffold(
//             appBar:
//                 AppBar(backgroundColor: const Color.fromARGB(238, 255, 250, 236)),
//             body: user != null
//                 ? SafeArea(
//                     top: true,
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           Container(
//                             color: const Color.fromARGB(238, 255, 250, 236),
//                             child: Column(
//                               children: [
//                                 ClipRRect(
//                                   borderRadius: BorderRadius.circular(20),
//                                   child: Image.asset(
//                                     'aseste/AdvS-logos_black.png',
//                                     width: 200,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                                 FutureBuilder(
//                                   future: FirebaseFirestore.instance
//                                       .collection('uaers')
//                                       .where('uid',
//                                           isEqualTo: FirebaseAuth
//                                               .instance.currentUser!.uid)
//                                       .get(),
//                                   builder: (context,
//                                       AsyncSnapshot<QuerySnapshot> snapshot) {
//                                     if (snapshot.hasData) {
//                                       return NotificationListener<
//                                           OverscrollIndicatorNotification>(
//                                         onNotification: (overSc) {
//                                           overSc.disallowIndicator();
//                                           return false;
//                                         },
//                                         child: ListView.builder(
//                                             itemCount: snapshot.data!.docs.length,
//                                             shrinkWrap: true,
//                                             itemBuilder: (context, i) {
//                                               var data = snapshot.data!.docs[i];
//                                               return Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(
//                                                     ' الأسم الشخصي :${data['name']}',
//                                                     style: const TextStyle(
//                                                         color: Color.fromARGB(
//                                                             255, 0, 0, 0),
//                                                         fontSize: 18,
//                                                         fontFamily:
//                                                             'NotoKufiArabic',
//                                                         fontWeight:
//                                                             FontWeight.bold),
//                                                   ),
//                                                   Text(
//                                                     ' إسم المحل : ${data['NameShop']}',
//                                                     style: const TextStyle(
//                                                         color: Color.fromARGB(
//                                                             255, 0, 0, 0),
//                                                         fontSize: 18,
//                                                         fontFamily:
//                                                             'NotoKufiArabic',
//                                                         fontWeight:
//                                                             FontWeight.bold),
//                                                   ),
//                                                   Text(
//                                                     ' عنوان المحل :${data['Add']}',
//                                                     style: const TextStyle(
//                                                         color: Color.fromARGB(
//                                                             255, 0, 0, 0),
//                                                         fontSize: 20,
//                                                         fontFamily:
//                                                             'NotoKufiArabic',
//                                                         fontWeight:
//                                                             FontWeight.bold),
//                                                   ),
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Text(
//                                                         ' رقم الهاتف :${data['Phone']}',
//                                                         style: const TextStyle(
//                                                           color: Color.fromARGB(
//                                                               255, 0, 0, 0),
//                                                           fontSize: 18,
//                                                           fontFamily:
//                                                               'NotoKufiArabic',
//                                                         ),
//                                                       ),
//                                                       Text(
//                                                         '    رقم هاتف المحل :   ${data['PhoneShop']}    ',
//                                                         style: const TextStyle(
//                                                           color: Color.fromARGB(
//                                                               255, 0, 0, 0),
//                                                           fontSize: 18,
//                                                           fontFamily:
//                                                               'NotoKufiArabic',
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               );
//                                             }),
//                                       );
//                                     } else {
//                                       return const CircularProgressIndicator();
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
                          
//                           const SizedBox(
//                             height: 6,
//                           ),
          
//                           Column(
//                             children: [
//                               FutureBuilder<QuerySnapshot>(
//                                   future: FirebaseFirestore.instance
//                                       .collection('AdvS')
//                                       .where('User',
//                                           isEqualTo: user!
//                                               .uid) // تحديد المستندات التي تحتوي على معرف المستخدم
//                                       .get(),
//                                   builder: (context, snapshot) {
//                                     if (snapshot.connectionState ==
//                                         ConnectionState.waiting) {
//                                       return const Center(
//                                           child: CircularProgressIndicator());
//                                     }
//                                     final documents = snapshot.data!.docs;
//                                     return MasonryGridView.builder(
//                                         gridDelegate:
//                                             const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//                                           crossAxisCount: 2,
//                                         ),
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         shrinkWrap: true,
//                                         itemCount: documents.length,
//                                         itemBuilder: (context, i) {
//                                           Map<String, dynamic> data =
//                                               snapshot.data!.docs[i].data()
//                                                   as Map<String, dynamic>;
//                                           return ClipRRect(
//                                             borderRadius:
//                                                 BorderRadius.circular(20),
//                                             child: Image.network(
//                                               data['ImageAdvs'],
//                                               width: 200,
//                                               // fit: BoxFit.cover,
//                                             ),
//                                           );
//                                         });
//                                   }),
//                             ],
//                           ),
//                           ElevatedButton(
//                             onPressed: () async {
//                               // الأمر الذي يتم تنفيذه عند النقر على زر تسجيل الخروج
//                               try {
//                                 await _auth.signOut();
//                                 // ignore: use_build_context_synchronously
//                                 Navigator.pushReplacementNamed(
//                                     context, '/logine');
//                                 return;
//                               } catch (e) {
//                                 const Center(
//                                   child: Text(
//                                       'حصل خطاء غير متوقع الرجاء الأتصال بقريق الدعم 777995591'),
//                                 );
//                                 print('حدث خطأ أثناء تسجيل الخروج: $e');
//                               }
//                             },
//                             child: const Text('تسجيل الخروج'),
//                           ),
//                         ],
//                       ),
//                     ),
//                   )
//                 : Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text('انت لست '),
//                       MaterialButton(
//                           minWidth: double.infinity,
//                           shape: const BorderDirectional(
//                             start: BorderSide(color: Colors.black),
//                             bottom: BorderSide(color: Colors.black),
//                             top: BorderSide(color: Colors.black),
//                             end: BorderSide(color: Colors.black),
//                           ),
//                           color: const Color.fromARGB(255, 255, 227, 144),
//                           onPressed: () {
//                             Navigator.of(context).push(MaterialPageRoute(
//                                 builder: (context) => const Login()));
//                           },
//                           child: const Text(
//                             '  قم بتسجيل الدخول وأحصل على المميزات الأخرى      ',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           )),
          
//                       // ElevatedButton.icon(
          
//                       //     onPressed: () => Navigator.pop(context),
//                       //     icon: const Icon(Icons.close),
//                       //     label: const Text(''))
//                     ],
//                   ),
//           ),
//         ));
//   }
// }
