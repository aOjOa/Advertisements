// // ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables, depend_on_referenced_packages, deprecated_member_use

// import 'package:aaddvvs/widget/text_widget.dart';
// import 'package:aaddvvs/screen/googelMap_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class sohuadsv extends StatefulWidget {
//   final Map<String, dynamic> showadvss;
//   // ignore: prefer_const_constructors_in_immutables
//   sohuadsv({super.key, required this.showadvss});

//   @override
//   State<sohuadsv> createState() => _sohuadsvState();
// }

// class _sohuadsvState extends State<sohuadsv> {
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//         textDirection: TextDirection.rtl,
//         child: Scaffold(
//             backgroundColor: const Color.fromARGB(249, 255, 255, 255),
//             body: SafeArea(
//               child: NotificationListener<OverscrollIndicatorNotification>(
//                   onNotification: (overSc) {
//                     overSc.disallowIndicator();
//                     return false;
//                   },
//                   child: SingleChildScrollView(
//                     child: Column(
//                       children: <Widget>[
//                         Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SizedBox(
//                                 width: MediaQuery.of(context).size.width,
//                                 // height:MediaQuery.of(context).size.height / 12 * 5,
//                                 child: ClipRRect(
//                                     borderRadius: const BorderRadius.vertical(
//                                         top: Radius.circular(30)),
//                                     child: Image.network(
//                                         widget.showadvss['ImageAdvs'])),
//                               ),
//                               // const SizedBox(
//                               //   height: 10.0,
//                               // ),
//                               Container(
//                                 decoration: const BoxDecoration(
//                                     color: Color.fromARGB(255, 255, 250, 250),
//                                     borderRadius: BorderRadius.vertical(
//                                         bottom: Radius.circular(30))),
//                                 padding:
//                                     const EdgeInsets.only(left: 20, right: 20),
//                                 child: Column(
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             const Text(
//                                               'أسم المنتج :  ',
//                                               style: TextStyle(
//                                                   fontSize: 12.5,
//                                                   color: Color.fromARGB(
//                                                       255, 41, 41, 41),
//                                                   fontFamily: 'NotoKufiArabic',
//                                                   fontWeight: FontWeight.w900),
//                                             ),
//                                             Text(
//                                               '${widget.showadvss['nameAdvS']}',
//                                               style: const TextStyle(
//                                                   fontSize: 18.0,
//                                                   color: Color.fromARGB(
//                                                       255, 170, 18, 18),
//                                                   fontFamily: 'NotoKufiArabic',
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                           ],
//                                         ),
//                                         MaterialButton(
//                                           onPressed: () {
//                                             showModalBottomSheet(
//                                                 //عرض القامه في الشاشة كامله
//                                                 isScrollControlled: true,
//                                                 context: context,
//                                                 shape:
//                                                     const RoundedRectangleBorder(
//                                                         borderRadius:
//                                                             BorderRadius.only(
//                                                                 topLeft: Radius
//                                                                     .circular(
//                                                                         100),
//                                                                 topRight: Radius
//                                                                     .circular(
//                                                                         20))),
//                                                 builder: (context) => mm()
//                                                 // Navigator.push(
//                                                 //     context,
//                                                 //     MaterialPageRoute(
//                                                 //         builder: (context) => mm()));
//                                                 );
//                                           },
//                                           color: const Color.fromARGB(
//                                               255, 147, 189, 209),
//                                           elevation: 0.0,
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                                 BorderRadius.circular(18.0),
//                                           ),
//                                           child: const Text(
//                                             "عرض الموقع",
//                                             style: TextStyle(
//                                                 fontFamily: 'NotoKufiArabic',
//                                                 color: Color.fromARGB(
//                                                     255, 0, 0, 0),
//                                                 fontSize: 15),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 8.0,
//                                     ),
//                                     Row(
//                                       children: [
//                                         const Text(
//                                           'نبذه عن المنتج :',
//                                           style: TextStyle(
//                                               fontSize: 12.0,
//                                               color:
//                                                   Color.fromARGB(255, 0, 0, 0),
//                                               fontFamily: 'NotoKufiArabic',
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                         fun_data(
//                                           '${widget.showadvss['dataAdvse']}',
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 8.0,
//                                     ),

//                                     Row(
//                                       children: [
//                                         const Text(
//                                           'العنوان  :',
//                                           style: TextStyle(
//                                             fontSize: 12.0,
//                                             color: Color.fromARGB(255, 0, 0, 0),
//                                             fontFamily: 'NotoKufiArabic',
//                                           ),
//                                         ),
//                                         fun_data(
//                                           '${widget.showadvss['AddShop']}',
//                                         ),
//                                       ],
//                                     ),
//                                     // fun_data(' ${widget.showadvss['phoneShop']}',Icon(Icons.)),
//                                     const SizedBox(
//                                       width: 50,
//                                     ),
//                                     const SizedBox(
//                                       height: 8.0,
//                                     ),
//                                     Row(
//                                       children: [
//                                         const Text(
//                                           'السعر :',
//                                           style: TextStyle(
//                                               fontSize: 12.0,
//                                               color:
//                                                   Color.fromARGB(255, 0, 0, 0),
//                                               fontFamily: 'NotoKufiArabic',
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                         fun_data(
//                                             '${widget.showadvss['preas']}'),
//                                       ],
//                                     ),

//                                     Row(
//                                       children: [
//                                         const Text(
//                                           'للتواصل :',
//                                           style: TextStyle(
//                                               fontSize: 12.0,
//                                               color:
//                                                   Color.fromARGB(255, 0, 0, 0),
//                                               fontFamily: 'NotoKufiArabic',
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                         fun_data(
//                                           '${widget.showadvss['phoneShop']}',
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ]),
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: StreamBuilder(
//                               stream: FirebaseFirestore.instance
//                                   .collection('AdvS')
//                                   .snapshots(),
//                               builder: (context,
//                                   AsyncSnapshot<QuerySnapshot> snapshot) {
//                                 if (snapshot.hasData) {
//                                   return MasonryGridView.builder(
//                                     physics:
//                                         const NeverScrollableScrollPhysics(),
//                                     crossAxisSpacing: 10,
//                                     cacheExtent: 10,
//                                     mainAxisSpacing: 10,
//                                     // padding:
//                                     //  const EdgeInsets.only(left: 0, right: 0, top: 10),
//                                     gridDelegate:
//                                         const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//                                       crossAxisCount: 2,
//                                     ),
//                                     itemCount: snapshot.data!.docs.length,
//                                     itemBuilder: (context, index) {
//                                       Map<String, dynamic> data =
//                                           snapshot.data!.docs[index].data()
//                                               as Map<String, dynamic>;
//                                       // DocumentSnapshot img =
//                                       //     snapshot.data!.docs[index];
//                                       return InkWell(
//                                         onTap: () {
//                                           Navigator.of(context).push(
//                                               MaterialPageRoute(
//                                                   builder: (context) =>
//                                                       sohuadsv(
//                                                         showadvss:
//                                                             data['ImageAdvs'],
//                                                       )));
//                                         },
//                                         child: ClipRRect(
//                                             borderRadius:
//                                                 BorderRadius.circular(15),
//                                             child: Image.network(
//                                                 data['ImageAdvs'])),
//                                       );
//                                     },
//                                   );
//                                 } else {
//                                   return const Center(
//                                     child: Text('No Data'),
//                                   );
//                                 }
//                               }),
//                         ),
//                       ],
//                     ),
//                   )),
//             )));
//   }
// }
