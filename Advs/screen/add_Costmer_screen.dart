// // ignore_for_file: depend_on_referenced_packages, dead_code

// import 'package:aaddvvs/Advs/screen/advs.dart';
// import 'package:aaddvvs/Advs/widget/logine_widget.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class logine extends StatefulWidget {
//   @override
//   State<logine> createState() => _logineState();
// }

// TextEditingController aaa = TextEditingController();
// TextEditingController aaa1 = TextEditingController();
// TextEditingController aaa2 = TextEditingController();
// TextEditingController aaa3 = TextEditingController();
// TextEditingController aaa4 = TextEditingController();
// TextEditingController aaa5 = TextEditingController();
// TextEditingController aaa6 = TextEditingController();
// final firestoe = FirebaseFirestore.instance;

// Container ciled = Container();

// class _logineState extends State<logine> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }

//   //متغير تسجيل الدخول
//   late UserCredential userCredential;
//   final mykye = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     bool _isSigningUp = false;
//     bool _isHost = false;
//     return Directionality(
//         textDirection: TextDirection.rtl,
//         child: SafeArea(
//           child: Scaffold(
//             backgroundColor: const Color.fromARGB(249, 255, 255, 255),
//             appBar: AppBar(
//               elevation: 0,
//               backgroundColor: const Color.fromARGB(255, 255, 200, 72),
//             ),
//             body: Form(
//               key: mykye,
//               child: ListView(
//                 children: [
//                   Center(
//                     child: Container(
//                       padding: EdgeInsets.zero,
//                       margin: const EdgeInsets.only(top: 50),
//                       child: const Text(
//                         'سجل الدخول كـ عميل',
//                         style: TextStyle(
//                             color: Colors.blueGrey,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 25),
//                       ),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     margin: const EdgeInsets.only(top: 25),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             Expanded(
//                               child: mycontainar(
//                                   MediaQuery.of(context).size.height * 11 / 200,
//                                   MediaQuery.of(context).size.width,
//                                   // const Color.fromARGB(75, 186, 186, 172),
//                                   myTextfildes(aaa, 'إسم ')),
//                             ),
//                             Expanded(
//                               child: mycontainar(
//                                   MediaQuery.of(context).size.height * 11 / 200,
//                                   MediaQuery.of(context).size.width,
//                                   // const Color.fromARGB(75, 186, 186, 172),
//                                   myTextfildes(aaa1, 'إسم المحل')),
//                             )
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         mycontainar(
//                             MediaQuery.of(context).size.height * 11 / 200,
//                             MediaQuery.of(context).size.width,
//                             // const Color.fromARGB(75, 186, 186, 172),
//                             myTextfildes(aaa2, ' العنوان/ شارع ......الخ')),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: mycontainar(
//                                   MediaQuery.of(context).size.height * 11 / 200,
//                                   MediaQuery.of(context).size.width,
//                                   myTextfildes(aaa3, 'رقم الجوال')),
//                             ),
//                             Expanded(
//                               child: mycontainar(
//                                   MediaQuery.of(context).size.height * 11 / 200,
//                                   MediaQuery.of(context).size.width,
//                                   myTextfildes(aaa4, 'رقم المحل')),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         mycontainar(
//                             null, null, myTextfildes(aaa5, 'اسم المستخدم')),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         mycontainar(
//                             MediaQuery.of(context).size.height * 11 / 200,
//                             MediaQuery.of(context).size.width,
//                             myTextfildes(aaa6, 'كلمة المرور')),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         Switch(
//                           value: _isHost,
//                           onChanged: (value) {
//                             setState(() {
//                               _isHost = value;
//                             });
//                           },
//                         ),
//                         Container(
//                           width: MediaQuery.of(context).size.width * 100 / 200,
//                           height: MediaQuery.of(context).size.height * 12 / 200,
//                           decoration: BoxDecoration(
//                               color: const Color.fromARGB(255, 255, 200, 72),
//                               borderRadius: BorderRadius.circular(10)),
//                           child: MaterialButton(
//                               elevation: 0,
//                               hoverColor:
//                                   const Color.fromARGB(255, 7, 255, 127),
//                               onPressed: _isSigningUp
//                                   ? null
//                                   : () async {
//                                       setState(() {
//                                         _isSigningUp = false;
//                                       });

//                                       if (mykye.currentState!.validate()) {
//                                         var emm = aaa5.text.trim();
//                                         var paa = aaa6.text.trim();
//                                         try {
//                                           userCredential = await FirebaseAuth
//                                               .instance
//                                               .createUserWithEmailAndPassword(
//                                             email: emm,
//                                             password: paa,
//                                           );
//                                           await firestoe
//                                               .collection('uaers')
//                                               .doc(userCredential.user!.uid)
//                                               .set({
//                                             'name': aaa.text,
//                                             'NameShop': aaa1.text,
//                                             'Add': aaa2.text,
//                                             'Phone': aaa3.text,
//                                             'PhoneShop': aaa4.text,
//                                             'User': aaa5.text,
//                                             'Passwrd': aaa6.text,
//                                             'uid': FirebaseAuth
//                                                 .instance.currentUser!.uid,
//                                             'logineState': _isHost
//                                           });

//                                           // ignore: unnecessary_null_comparison
//                                           if (FirebaseAuth != null) {
//                                             Navigator.push(
//                                                 context,
//                                                 MaterialPageRoute(
//                                                     builder: (context) =>
//                                                         advs()));
//                                           }
//                                         } on FirebaseAuthException catch (e) {
//                                           if (e.code == 'weak-password') {
//                                             showDialog(
//                                               context: context,
//                                               builder: (context) => AlertDialog(
//                                                 title: Text('خطأ في الإنشاء'),
//                                                 content: Text(
//                                                     'كلمة المرور ضعيفة جدًا'),
//                                                 actions: [
//                                                   TextButton(
//                                                     onPressed: () =>
//                                                         Navigator.of(context)
//                                                             .pop(),
//                                                     child: Text('حسنًا'),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           } else if (e.code ==
//                                               'email-already-in-use') {
//                                             showDialog(
//                                               context: context,
//                                               builder: (context) => AlertDialog(
//                                                 title: const Text(
//                                                     'خطأ في الإنشاء'),
//                                                 content: const Text(
//                                                     'هذا البريد الإلكتروني مسجل بالفعل'),
//                                                 actions: [
//                                                   TextButton(
//                                                     onPressed: () =>
//                                                         Navigator.of(context)
//                                                             .pop(),
//                                                     child: const Text('حسنًا'),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           }
//                                         }
//                                         setState(() {
//                                           _isSigningUp = true;
//                                         });
//                                       } else {
//                                         return;
//                                       }
//                                     },
//                               child: const Center(
//                                 child: Text(
//                                   'دخــول',
//                                   style: TextStyle(
//                                       color: Color.fromARGB(255, 255, 255, 255),
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                               )),
//                         ),
//                         Container(
//                           margin: const EdgeInsets.only(left: 50, top: 20),
//                           child: const Row(
//                             children:  [
//                               Text(
//                                 'تـسـجـل الـدخـول...؟',
//                                 style: TextStyle(
//                                     color: Color.fromARGB(255, 57, 119, 150),
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ));
//   }
// }
