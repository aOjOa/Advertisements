// // import 'package:advs/signup.dart';
// // ignore_for_file: depend_on_referenced_packages, use_build_context_synchronously, sized_box_for_whitespace

// import 'package:aaddvvs/Advs/advs.dart';
// import 'package:aaddvvs/widget/logine_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class Login2 extends StatefulWidget {
//   @override
//   State<Login2> createState() => _LoginState();
// }

// TextEditingController email = TextEditingController();
// TextEditingController paas = TextEditingController();
// bool obpass = true;

// class _LoginState extends State<Login2> {
//   late Position _currentPosition;
//   late GoogleMapController mapController;
//   final Set<Marker> _markers = {};
//   late String _userId;

//   @override
//   void initState() {
//     super.initState();
//     _getCurrentUser();
//     _getCurrentLocation();
//   }

//   void _getCurrentUser() async {
//     setState(() {
//       var user = FirebaseAuth.instance.currentUser;
//       _userId = user!.uid;
//     });
//   }

//   void _getCurrentLocation() async {
//     final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//     setState(() {
//       _currentPosition = position;
//       _markers.add(Marker(
//         markerId: const MarkerId('user_location'),
//         position: LatLng(_currentPosition.latitude, _currentPosition.longitude),
//         infoWindow: const InfoWindow(
//           title: 'Your Location',
//         ),
//       ));
//       _updateLocationInFirestore();
//     });
//   }

//   void _updateLocationInFirestore() async {
//     await FirebaseFirestore.instance.collection('uaers').doc(_userId).update({
//       'location':
//           GeoPoint(_currentPosition.latitude, _currentPosition.longitude)
//     });
//   }

//   void _onMapCreated(GoogleMapController controller) {
//     mapController = controller;
//   }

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
//                         fontSize: 20,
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
//                                   color: Color.fromARGB(255, 255, 200, 72)),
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
//                                   color: Color.fromARGB(255, 255, 200, 72)),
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
//                       height: 50,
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
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     TextButton(
//                       onPressed: () {
//                         // Navigator.push(context,
//                         //     MaterialPageRoute(builder: (context) => logine()));
//                       },
//                       child: const Text(
//                         "Sign Up ",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 18),
//                       ),
//                     ),
//                     const Text(
//                       "إنشاء حساب جديد",
//                       style: TextStyle(
//                           color: Color.fromARGB(255, 0, 82, 206),
//                           fontWeight: FontWeight.w600,
//                           fontSize: 18),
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
//           Container(
//             // ignore: unnecessary_null_comparison
//             child: _currentPosition == null
//                 ? const CircularProgressIndicator()
//                 : GoogleMap(
//                     onMapCreated: _onMapCreated,
//                     initialCameraPosition: CameraPosition(
//                       target: LatLng(_currentPosition.latitude,
//                           _currentPosition.longitude),
//                       zoom: 11.0,
//                     ),
//                     markers: _markers,
//                   ),
//           )
//         ],
//       ),
//     );
//   }
// }
