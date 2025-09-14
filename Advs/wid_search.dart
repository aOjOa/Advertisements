// // ignore_for_file: camel_case_types, depend_on_referenced_packages, prefer_final_fields, unnecessary_overrides

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// class ccccccc extends SearchDelegate {
//   CollectionReference _collectionReference =
//       FirebaseFirestore.instance.collection("AdvS");
//   @override
//   String get query => super.query;

//   @override
//   List<Widget> buildActions(BuildContext context) {
//     return <Widget>[
//       // IconButton(
//       //     onPressed: () {
//       //       if (query.isEmpty) {
//       //         const Center(
//       //           child: Text('mmmmmm'),
//       //         );
//       //       } else {
//       //         query = '';
//       //       }
//       //     },
//       //     icon: const Icon(Icons.close))
//     ];
//   }

//   @override
//   Widget buildLeading(BuildContext context) {
//     return IconButton(
//         onPressed: () {
//           Navigator.of(context).pop();
//         },
//         icon: const Icon(Icons.arrow_back));
//   }

//   @override
//   Widget buildResults(BuildContext context) {
//     const Color.fromARGB(0, 251, 255, 30);

//     return StreamBuilder<QuerySnapshot>(
//         stream: _collectionReference.snapshots().asBroadcastStream(),
//         builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
//           if (!snapshot.hasData) {
//             return const Center(child: CircularProgressIndicator());
//           } else {
//             if (snapshot.data!.docs
//                 .where((QueryDocumentSnapshot element) => element['nameAdvS']
//                     .toString()
//                     .toLowerCase()
//                     .contains(query.toLowerCase()))
//                 .isEmpty) {
//               return const Center(
//                 child: Text('لم يتم العثور على نتائج'),
//               );
//             } else {
//               return MasonryGridView(
//                 crossAxisSpacing: 10,
//                 //cacheExtent: 1,
//                 mainAxisSpacing: 15,
//                 gridDelegate:
//                     const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2),
//                 children: [
//                   ...snapshot.data!.docs
//                       .where((QueryDocumentSnapshot element) =>
//                           element['nameAdvS']
//                               .toString()
//                               .toLowerCase()
//                               .contains(query.toLowerCase()))
//                       .map((QueryDocumentSnapshot data) {
//                     data.get('nameAdvS');

//                     return InkWell(
//                       onTap: () {
//                         // Navigator.of(context).push(MaterialPageRoute(
//                         //     builder: (context) => sohuadsv(
//                         //           showadvss:image[''],
//                         //)
//                         // )
//                         // );
//                       },
//                       child: Column(children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: Image.network(
//                             data['ImageAdvs'],
//                           ),
//                         ),
//                         // Text(titel),
//                       ]),
//                     );
//                   })
//                 ],
//               );
//             }
//           }
//         });
//   }

//   @override
//   Widget buildSuggestions(BuildContext context) {
//     return const Center(
//       child: Text('قم بالبحث عن ما تريد '),
//     );
//   }
// }


// // class ccccccc extends SearchDelegate {
// //   @override
// //   String get query => super.query;

// //   @override
// //   List<Widget> buildActions(BuildContext context) {
// //     return [
// //       IconButton(
// //           icon: const Icon(Icons.clear),
// //           onPressed: () {
// //             query = '';
// //           }),
// //     ];
// //   }

// //   @override
// //   Widget buildLeading(BuildContext context) {
// //     return IconButton(
// //         onPressed: () {
// //           close(context, '');
// //         },
// //         icon: const Icon(Icons.arrow_back));
// //   }

// //   @override
// //   Widget buildResults(BuildContext context) {
// //     const Color.fromARGB(0, 251, 255, 30);

// //     return StreamBuilder<QuerySnapshot>(
// //         stream: FirebaseFirestore.instance
// //             .collection('AdvS')
// //             .where('nameAdvS', arrayContains: query.toLowerCase())
// //             .snapshots(),
// //         builder: (context, snapshot) {
// //           if (snapshot.connectionState == ConnectionState.waiting) {
// //             return const Center(child: CircularProgressIndicator());

// //             // ignore: unrelated_type_equality_checks
// //           }
// //           if (ConnectionState != ConnectionState.active) {
// //             const Column(
// //               crossAxisAlignment: CrossAxisAlignment.center,
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Icon(
// //                   Icons.wifi_off,
// //                   color: Colors.red,
// //                 ),
// //                 Center(
// //                   child: Text(
// //                     'تأكد من أتصالك بالأنترنت',
// //                     style: TextStyle(
// //                         color: Color.fromARGB(255, 0, 0, 0),
// //                         fontWeight: FontWeight.w600,
// //                         fontSize: 25),
// //                   ),
// //                 ),
// //               ],
// //             );
// //           } else {
// //             if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
// //               return const Center(
// //                 child: Text('لم يتم العثور على نتائج'),
// //               );
// //             }
// //           }
// //           return MasonryGridView.builder(
// //             crossAxisSpacing: 10,
// //             cacheExtent: 10,
// //             mainAxisSpacing: 10,
// //             // padding:
// //             //  const EdgeInsets.only(left: 0, right: 0, top: 10),
// //             gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
// //               crossAxisCount: 2,
// //             ),
// //             itemCount: snapshot.data!.docs.length,

// //             itemBuilder: (context, index) {
// //               var data = snapshot.data!.docs[index].get('ImageAdvs');
// //               return InkWell(
// //                 onTap: () {
// //                   Navigator.of(context).push(MaterialPageRoute(
// //                       builder: (context) => sohuadsv(
// //                             showadvss: data,
// //                           )));
// //                 },
// //                 child: ClipRRect(
// //                   borderRadius: BorderRadius.circular(15),
// //                   child: Image.network(
// //                     '${data['ImageAdvs']}',
// //                   ),
// //                 ),
// //               );
// //             },
// //           );
// //         });
// //   }

// //   @override
// //   Widget buildSuggestions(BuildContext context) {
// //     return ConnectionState == ConnectionState.active
// //         ? const Center(
// //             child: Text('قم بالبحث عن ما تريد '),
// //           )
// //         : const Column(
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Icon(
// //                 Icons.wifi_off,
// //                 color: Colors.red,
// //               ),
// //               Center(
// //                 child: Text(
// //                   'تأكد من أتصالك بالأنترنت',
// //                   style: TextStyle(
// //                       color: Color.fromARGB(255, 0, 0, 0),
// //                       fontWeight: FontWeight.w600,
// //                       fontSize: 25),
// //                 ),
// //               ),
// //             ],
// //           );
// //   }
// // }
