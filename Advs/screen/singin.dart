// // ignore_for_file: depend_on_referenced_packages

// import 'package:aaddvvs/screen/advs.dart';
// import 'package:aaddvvs/widget/logine_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// // ignore: camel_case_types
// class signup extends StatefulWidget {
//   const signup({super.key});

//   @override
//   State<signup> createState() => _signupState();
// }

// TextEditingController a1 = TextEditingController();
// TextEditingController a2 = TextEditingController();
// TextEditingController a3 = TextEditingController();

// // ignore: camel_case_types
// class _signupState extends State<signup> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         // brightness: Brightness.light,
//         backgroundColor: Colors.white,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: const Icon(
//             Icons.arrow_back_ios,
//             size: 20,
//             color: Color.fromARGB(255, 255, 226, 121),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 40),
//           height: MediaQuery.of(context).size.height - 50,
//           width: double.infinity,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               const Text(
//                 "... إنشاء حساب جديد",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               mycontainar(null, null, myTextfildes(a1, "Email")),

//               mycontainar(null, null, myTextfildes(a2, "Passowrd")),

//               mycontainar(null, null, myTextfildes(a3, "Confinre Password")),

//               Container(
//                 padding: const EdgeInsets.only(top: 2, left: 2),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(50),
//                   border: const Border(
//                     bottom: BorderSide(color: Colors.black),
//                     top: BorderSide(color: Colors.black),
//                     left: BorderSide(color: Colors.black),
//                     right: BorderSide(color: Colors.black),
//                   ),
//                 ),
//                 child: MaterialButton(
//                   minWidth: double.infinity,
//                   height: 50,
//                   onPressed: () async {
//                     var emm = a1.text.trim();
//                     var paa = a2.text.trim();
//                     try {
//                       var fire = (await FirebaseAuth.instance
//                               .createUserWithEmailAndPassword(
//                         email: emm,
//                         password: paa,
//                       ))
//                           .user;
//                       if (fire != null) {
//                         // ignore: use_build_context_synchronously
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => advs()));
//                       }
//                     } catch (e) {
//                       print(e);
//                     }
//                     // ignore: use_build_context_synchronously
//                     Navigator.of(context)
//                         .push(MaterialPageRoute(builder: (context) => advs()));
//                   },
//                   color: const Color.fromARGB(255, 255, 226, 121),
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(50),
//                   ),
//                   child: const Text(
//                     "SignUp",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.only(top: 100),
//                 height: 200,
//                 decoration: const BoxDecoration(
//                   image: DecorationImage(
//                       image: AssetImage("aseste/389.png"),
//                       fit: BoxFit.fitHeight),
//                 ),
//               ),
//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.center,
//               //   children: [
//               //     TextButton(
//               //       onPressed: () {
//               //         Navigator.push(context,
//               //             MaterialPageRoute(builder: (context) => Login()));
//               //       },
//               //       child: Text(" Login",
//               //           style: TextStyle(
//               //               color: Colors.black,
//               //               fontWeight: FontWeight.w600,
//               //               fontSize: 18)),
//               //     ),
//               //     Text(
//               //       " هل لديك حساب سابق ؟",
//               //     ),
//               //   ],
//               // )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
