// import 'dart:async';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// // ignore: camel_case_types, must_be_immutable
// class advss extends StatefulWidget {
//   const advss({super.key});

//   @override
//   State<advss> createState() => _advssState();
// }

// class _advssState extends State<advss> {
//   final db = FirebaseFirestore.instance;
//   late StreamSubscription sub;
//   late Map data;

//   @override
//   void initState() {
//     sub = db.collection('AdvS').doc().snapshots().listen((snap) {
//       setState(() {
//         data = snap.data as Map;
//       });
//     });
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

// class MyWidget extends StatelessWidget {
//   MyWidget({super.key});

//   final db = FirebaseFirestore.instance;

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) => advs,
//       child: StreamBuilder<DocumentSnapshot>(
//         stream: db.collection('AdvS').doc().snapshots(),
//         builder: (context, snapshot) {
//           Map data = snapshot.data!.data as Map;

//           return Container(
//             child: Text(data['nema'] ?? 'default'),
//           );
//         },
//       ),
//     );
//   }
// }
