// import 'package:aaddvvs/Advs/showadvs.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// // ignore: camel_case_types
// class advs_get_data extends StatelessWidget {
//   const advs_get_data({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8),
//       child: NotificationListener<OverscrollIndicatorNotification>(
//         onNotification: (overSc) {
//           overSc.disallowIndicator();
//           return false;
//         },
//         child: StreamBuilder(
//             stream: FirebaseFirestore.instance.collection('AdvS').snapshots(),
//             builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Center(
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
//                         color: Color.fromARGB(255, 0, 0, 0),
//                       ),
//                     ),
//                   ],
//                 );
//               }

//               if (snapshot.hasError) {
//                 return Center(
//                   child: Text('Error${snapshot.error}'),
//                 );
//               }
//               if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
//                 return MasonryGridView.builder(
//                   crossAxisSpacing: 10,
//                   cacheExtent: 10,
//                   mainAxisSpacing: 10,
//                   // padding:
//                   //  const EdgeInsets.only(left: 0, right: 0, top: 10),
//                   gridDelegate:
//                       const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                   ),
//                   itemCount: snapshot.data!.docs.length,
//                   itemBuilder: (context, index) {
//                     Map<String, dynamic> data = snapshot.data!.docs[index]
//                         .data() as Map<String, dynamic>;
//                     // DocumentSnapshot img = snapshot.data!.docs[i];
//                     return InkWell(
//                       onTap: () {
//                         Navigator.of(context).push(MaterialPageRoute(
//                             builder: (context) => sohuadsv(
//                                   showadvss: data,
//                                 ),
//                             fullscreenDialog: true));
//                       },
//                       child: ClipRRect(
//                           borderRadius: BorderRadius.circular(15),
//                           child: Image.network(data['ImageAdvs'])),
//                     );
//                   },
//                 );
//               }
//               return const Center(
//                 child: Text('No Data'),
//               );
//             }),
//       ),
//     );
//   }
// }
