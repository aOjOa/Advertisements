// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

Row fun_data(tex1, {required}) {
  return Row(
    children: [
      const SizedBox(width: 10),
      Text(
        tex1,
        style: const TextStyle(
          // fontSize: 15.0,
          fontFamily: 'NotoKufiArabic',
          //fontWeight: FontWeight.w100,
          color: Color.fromARGB(255, 11, 33, 160),
        ),
      ),
    ],
  );
}
