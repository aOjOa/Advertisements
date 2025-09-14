// import 'package:aaddvvs/Advs/showadvs.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// // ignore: camel_case_types
// class search extends StatefulWidget {
//   const search({super.key});

//   @override
//   State<search> createState() => _searchState();
// }

// TextEditingController searched = TextEditingController();

// CollectionReference _collectionReference =
//     FirebaseFirestore.instance.collection("AdvS");

// String wriet = '';

// // ignore: camel_case_types
// class _searchState extends State<search> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: TextFormField(
//         onChanged: (value) {
//           setState(() {
//             wriet = value;
//           });
//         },
//         decoration: const InputDecoration(
//           icon: Icon(Icons.search),
//           hintText: 'Search',
//         ),
//       )),
//       body: StreamBuilder<QuerySnapshot>(
//           stream: _collectionReference.snapshots().asBroadcastStream(),
//           builder:
//               (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
//             if (!snapshot.hasData) {
//               return const Center(child: CircularProgressIndicator());
//             } else {
//               if (snapshot.data!.docs
//                   .where((QueryDocumentSnapshot element) => element['nameAdvS']
//                       .toString()
//                       .toLowerCase()
//                       .contains(wriet.toLowerCase()))
//                   .isEmpty) {
//                 return const Center(
//                   child: Text('لم يتم العثور على نتائج'),
//                 );
//               } else {
//                 return MasonryGridView(
//                   crossAxisSpacing: 10,
//                   //cacheExtent: 1,
//                   mainAxisSpacing: 15,
//                   gridDelegate:
//                       const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2),
//                   children: [
//                     ...snapshot.data!.docs
//                         .where((QueryDocumentSnapshot element) =>
//                             element['nameAdvS']
//                                 .toString()
//                                 .toLowerCase()
//                                 .contains(wriet.toLowerCase()))
//                         .map((QueryDocumentSnapshot data) {
//                       final titel = data.get('nameAdvS');
//                       final image = data['ImageAdvs'];

//                       return InkWell(
//                         onTap: () {
//                           Navigator.of(context).push(MaterialPageRoute(
//                               builder: (context) =>
//                                   sohuadsv(showadvss: image)));
//                         },
//                         child: Column(children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(20),
//                             child: Image.network(
//                               image,
//                             ),
//                           ),
//                           Text(titel),
//                         ]),
//                       );
//                     })
//                   ],
//                 );
//               }
//             }
//           }),
//     );
//   }

//   Widget buildSuggestions(BuildContext context) {
//     return const Center(
//       child: Text('قم بالبحث عن ما تريد '),
//     );
//   }
// }
