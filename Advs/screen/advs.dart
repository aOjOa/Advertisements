// // ignore_for_file: depend_on_referenced_packages, avoid_function_literals_in_foreach_calls, prefer_typing_uninitialized_variables, deprecated_member_use

// import 'package:aaddvvs/Block_firebase/cubet/cuobet.dart';
// import 'package:aaddvvs/Block_firebase/cubet/steate.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// // ignore: camel_case_types
// class advs extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: BlocProvider(
//         create: (context) => AppCubit(),
//         child: BlocConsumer<AppCubit, Appstates>(
//           listener: (context, states) {},
//           builder: (context, states) {
            
//             return Scaffold(
//               backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//               bottomNavigationBar: BottomNavigationBar(
//                 unselectedItemColor: const Color.fromARGB(221, 32, 32, 32),
//                 fixedColor: const Color.fromARGB(214, 255, 231, 92),
//                 currentIndex: AppCubit.get(context).nav,

//                 onTap: (index) {
//                   AppCubit.get(context).ButtennavBare(index);
//                 },

//                 items: const [
//                   BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.add), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
//                 ],
//               ),

//               body: AppCubit.get(context).secrin
//                            [AppCubit.get(context).nav],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
