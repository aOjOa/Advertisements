// // import 'package:advs/signup.dart';
// // ignore_for_file: depend_on_referenced_packages, use_build_context_synchronously, sized_box_for_whitespace

// import 'package:aaddvvs/screen/advs.dart';
// import 'package:aaddvvs/widget/logine_widget.dart';
// import 'package:aaddvvs/screen/add_Costmer_screen.dart';
// import 'package:aaddvvs/screen/singin.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// TextEditingController email = TextEditingController();
// TextEditingController paas = TextEditingController();
// bool obpass = true;

// class _LoginState extends State<Login> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: myLogin(context),
//     );
//   }

//   Container myLogin(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       height: MediaQuery.of(context).size.height,
//       width: double.infinity,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 const Column(
//                   children: [
//                     SizedBox(
//                       height: 20,
//                     ),
//                     Text(
//                       "! تسجيل الدخول الي حسابك ",
//                       style: TextStyle(
//                         fontSize: 25,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ],
//                 ),
//                 mycontainar(null, null, myTextfildes(email, "Email")),

//                 mycontainar(
//                   null,
//                   null,
//                   TextFormField(
//                       controller: paas,
//                       obscureText: obpass,
//                       decoration: InputDecoration(
//                           enabledBorder: OutlineInputBorder(
//                               borderSide: const BorderSide(
//                                   color: Color.fromARGB(255, 255, 226, 121)),
//                               borderRadius: BorderRadius.circular(10)),
//                           focusedBorder: OutlineInputBorder(
//                               borderSide: const BorderSide(
//                                   color: Color.fromARGB(255, 0, 0, 0)),
//                               borderRadius: BorderRadius.circular(10)),
//                           // errorBorder: OutlineInputBorder(
//                           //   borderSide: const BorderSide(color: Color.fromARGB(255, 255, 72, 72)),
//                           //   borderRadius: BorderRadius.circular(40),
//                           // ),
//                           focusedErrorBorder: OutlineInputBorder(
//                               borderSide: const BorderSide(
//                                   color: Color.fromARGB(255, 255, 226, 121)),
//                               borderRadius: BorderRadius.circular(10)),
//                           hintText: 'passwerd',
//                           prefixIcon: const Icon(Icons.password),
//                           suffixIcon: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 obpass = !obpass;
//                               });
//                             },
//                             child: const Icon(Icons.visibility),
//                           ))),
//                 ),
//                 //  mycontainar(null, null, myTextfildes(paas, "Passwerd")),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 40),
//                   child: Container(
//                     padding: const EdgeInsets.only(top: 2, left: 2),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(50),
//                       border: const Border(
//                         bottom: BorderSide(color: Colors.black),
//                         top: BorderSide(color: Colors.black),
//                         left: BorderSide(color: Colors.black),
//                         right: BorderSide(color: Colors.black),
//                       ),
//                     ),
//                     child: MaterialButton(
//                       minWidth: double.infinity,
//                       height: 50.0,
//                       onPressed: () async {
//                         var emm = email.text.trim();
//                         var paa = paas.text.trim();
//                         try {
//                           var fire = (await FirebaseAuth.instance
//                                   .signInWithEmailAndPassword(
//                             email: emm,
//                             password: paa,
//                           ))
//                               .user;
//                           if (fire != null) {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => advs()));
//                           }
//                         } catch (e) {
//                           const Center(
//                             child: Text(
//                                 'حصل خطاء غير متوقع الرجاء الأتصال بقريق الدعم 777995591'),
//                           );
//                           print(e);
//                         }
//                       },
//                       color: const Color.fromARGB(255, 255, 226, 121),
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(50),
//                       ),
//                       child: const Text(
//                         "Login",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => logine()));
//                       },
//                       child: Container(
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: const Color.fromARGB(255, 255, 226, 121),
//                           borderRadius: BorderRadius.circular(50),
//                           border: const Border(
//                             bottom: BorderSide(color: Colors.black),
//                             top: BorderSide(color: Colors.black),
//                             left: BorderSide(color: Colors.black),
//                             right: BorderSide(color: Colors.black),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "   إنشاء حساب صاحب بقالة   ",
//                             style: TextStyle(
//                                 color: Color.fromARGB(255, 0, 0, 0),
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 18),
//                           ),
//                         ),
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => const signup()));
//                       },
//                       child: Container(
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: const Color.fromARGB(255, 255, 226, 121),
//                           borderRadius: BorderRadius.circular(50),
//                           border: const Border(
//                             bottom: BorderSide(color: Colors.black),
//                             top: BorderSide(color: Colors.black),
//                             left: BorderSide(color: Colors.black),
//                             right: BorderSide(color: Colors.black),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "     إنشاء حساب مستخدم     ",
//                             style: TextStyle(
//                                 color: Color.fromARGB(255, 0, 0, 0),
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 18),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Container(
//                 //   padding: const EdgeInsets.only(top: 100),
//                 //   height: 200,
//                 //   decoration: const BoxDecoration(
//                 //     image: DecorationImage(
//                 //         image: AssetImage("aseste/404.png"),
//                 //         fit: BoxFit.fitHeight),
//                 //   ),
//                 // ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
