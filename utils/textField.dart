import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
Textfildes(
  TextEditingController controller,
  String hintText,
  returnText,
) {
  return TextFormField(
    validator: (val) {
      if (val!.isNotEmpty) {
        return null;
      } else {
        return returnText;
      }
    },
    controller: controller,
    decoration: InputDecoration(
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Color.fromARGB(255, 255, 200, 72)),
            borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color.fromARGB(255, 0, 0, 0)),
            borderRadius: BorderRadius.circular(10)),
        focusedErrorBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Color.fromARGB(255, 255, 200, 72)),
            borderRadius: BorderRadius.circular(10)),
        hoverColor: Colors.amber),
  );
}
