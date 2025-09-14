import 'package:flutter/material.dart';

Containers(double? weight, height, border, Widget child) {
  return Container(
    height: height,
    width: weight,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(border),
      color: Colors.black,
    ),
    child: child,
  );
}
