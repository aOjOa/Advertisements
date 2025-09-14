import 'package:flutter/material.dart';

class My_Conteinr extends StatelessWidget {
  My_Conteinr({required this.Tital, required this.value});
  final String Tital;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 10 / 4, left: 10 / 4, top: 10 / 2),
      width: MediaQuery.of(context).size.width / 2.3,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(Tital,
                  style: TextStyle(
                    fontFamily: 'NotoKufiArabic',
                    fontSize: 15.0,
                    color: Color(hexColor('#555b6e')),
                    fontWeight: FontWeight.w400,
                  )),
              SizedBox(
                height: 10.0,
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width / 3,
                child: Divider(
                  color: Colors.blueGrey.shade200,
                  thickness: 1.0,
                ),
              ),
            ],
          ),
          // Icon(
          //   Icons.production_quantity_limits,
          //   size: 30.0,
          // )
        ],
      ),
    );
  }

  int hexColor(String color) {
    String newColor = '0xff' + color;
    newColor = newColor.replaceAll('#', '');
    int finalColor = int.parse(newColor);
    return finalColor;
  }
}
