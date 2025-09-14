import 'package:aaddvvs/models/uoser_model.dart';
import 'package:aaddvvs/utils/container.dart';
import 'package:aaddvvs/utils/textField.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController name = TextEditingController();
    TextEditingController number = TextEditingController();
    TextEditingController descrebion = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController passwerd = TextEditingController();

    // UoserModel _uoserModel;

    return Scaffold(
      body: Container(
        child: Column(
          children: <Widget>[
            Containers(50, 20, 40,
                Textfildes(name, 'Name-->', '.. لايجب ترك الحقل فارغاَ')),
            Containers(
                50,
                20,
                40,
                Textfildes(
                    number, 'PhoneNumber-->', '.. لايجب ترك الحقل فارغاَ')),
            Containers(
                50,
                20,
                40,
                Textfildes(
                    descrebion, 'Descrebion-->', '.. لايجب ترك الحقل فارغاَ')),
            Containers(50, 20, 40,
                Textfildes(email, 'Email-->', '.. لايجب ترك الحقل فارغاَ')),
            Containers(
                50,
                20,
                40,
                Textfildes(
                    passwerd, 'passweard-->', '.. لايجب ترك الحقل فارغاَ')),
            Spacer(),
            ElevatedButton(onPressed: () {}, child: const Text('Login'))
          ],
        ),
      ),
    );
  }
}
