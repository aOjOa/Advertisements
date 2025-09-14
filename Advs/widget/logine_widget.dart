import 'package:flutter/material.dart';

myTextfildes(
  controller,
  tex1,
) {
  return TextFormField(
    validator: (val) {
      if (val!.isNotEmpty) {
        return null;
      } else {
        return 'يوجد حقل لم تتم أضافة بيانات أليه';
      }
    },
    controller: controller,
    decoration: InputDecoration(
        hintText: tex1,
        enabledBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Color.fromARGB(255, 255, 200, 72)),
            borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color.fromARGB(255, 0, 0, 0)),
            borderRadius: BorderRadius.circular(10)),
        // errorBorder: OutlineInputBorder(
        //   borderSide: const BorderSide(color: Color.fromARGB(255, 255, 72, 72)),
        //   borderRadius: BorderRadius.circular(40),
        // ),
        focusedErrorBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Color.fromARGB(255, 255, 200, 72)),
            borderRadius: BorderRadius.circular(10)),
        hoverColor: Colors.amber),
  );
}

//
mycontainar(heit, widt, childd) {
  return Container(
    padding: const EdgeInsets.only(left: 20, right: 20),
    width: widt,
    height: heit,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
    child: childd,
  );
}
