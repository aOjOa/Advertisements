// ignore_for_file: depend_on_referenced_packages, prefer_typing_uninitialized_variables, prefer_const_constructors

import 'dart:io';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cool_alert/cool_alert.dart';

class addcostm extends StatefulWidget {
  @override
  State<addcostm> createState() => _addcostmState();
}

TextEditingController w2 = TextEditingController();

TextEditingController w3 = TextEditingController();

TextEditingController w4 = TextEditingController();

TextEditingController w5 = TextEditingController();

TextEditingController w6 = TextEditingController();

CollectionReference aadvs = FirebaseFirestore.instance.collection('AdvS');

// ignore: camel_case_types
class _addcostmState extends State<addcostm> {
  late Reference refImg;
  var nameAdvs, pris, dataAdva, addShop, phoneShop, imgeAdvs;
  final formdata = GlobalKey<FormState>();

  addAdvs() async {
    var formdat = formdata.currentState;
    if (formdata.currentState!.validate()) {
      formdat!.save();
      await refImg.putFile(File(file!.path));
      imgeAdvs = await refImg.getDownloadURL();
      await aadvs.add({
        'nameAdvS': nameAdvs,
        'preas': pris,
        'dataAdvse': dataAdva,
        'AddShop': addShop,
        'phoneShop': phoneShop,
        'ImageAdvs': imgeAdvs,
        'User': FirebaseAuth.instance.currentUser?.uid,
      });
    }
  }

  //اضافة الصوره
  XFile? file;

  uploadImag() async {
    // ignore: deprecated_member_use
    var imgapirk = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      file = imgapirk;
    });
    if (imgapirk != null) {
      file = XFile(imgapirk.path);
      var nameImages = basename(imgapirk.path);
      //توليد رقم لكل صوره جديده
      var random = Random().nextInt(100000000);
      nameImages = '$random$nameImages';
      //تم تولد الرقم

      refImg = FirebaseStorage.instance.ref('Advs/$nameImages');
      await refImg.putFile(File(file!.path));
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
          child: Container(
            color: Color.fromARGB(255, 218, 216, 216),
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                Form(
                    key: formdata,
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: Color.fromARGB(148, 143, 137, 137),
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(30))),
                          height: MediaQuery.of(context).size.height / 12 * 5,
                          width: MediaQuery.of(context).size.width,
                          // ignore: unnecessary_null_comparison
                          child: file == null
                              ? IconButton(
                                  onPressed: uploadImag,
                                  icon: Icon(
                                    Icons.add_a_photo_outlined,
                                    size: 50,
                                    color: Color.fromARGB(155, 78, 75, 75),
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20)),
                                  child: Image.file(
                                    File(file!.path),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                        MaterialButton(
                          minWidth: double.infinity,
                          color: Color.fromARGB(207, 255, 232, 23),
                          onPressed: uploadImag,
                          // tooltip: 'Pick Image',
                          child: Icon(
                            Icons.add_a_photo,
                          ),
                        ),
                        TextFormField(
                          controller: w3,
                          onSaved: (val) {
                            nameAdvs = val;
                          },
                          validator: (val) {
                            if (val!.isNotEmpty) {
                              return null;
                            } else {
                              return 'لايجب ان يكون فارغ';
                            }
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(207, 255, 232, 23)),
                                borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255)),
                                borderRadius: BorderRadius.circular(10)),
                            filled: false,
                            //fillColor: Colors.amber,
                            labelText: 'اسم المنتج',
                            labelStyle: TextStyle(
                              color: Color.fromARGB(207, 255, 232, 23),
                              fontSize: 15,
                              fontFamily: 'NotoKufiArabic',
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          controller: w4,
                          keyboardType: TextInputType.number,
                          onSaved: (val) {
                            pris = val;
                          },
                          validator: (val) {
                            if (val!.isNotEmpty) {
                              return null;
                            } else {
                              return 'لايجب ان يكون فارغ';
                            }
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(207, 255, 232, 23)),
                                borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255)),
                                borderRadius: BorderRadius.circular(10)),
                            filled: false,
                            //fillColor: Colors.amber,
                            labelText: 'سعر المنتج ',
                            labelStyle: TextStyle(
                              color: Color.fromARGB(207, 255, 232, 23),
                              fontSize: 15,
                              fontFamily: 'NotoKufiArabic',
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          controller: w5,
                          onSaved: (val) {
                            dataAdva = val;
                          },
                          validator: (val) {
                            if (val!.isNotEmpty) {
                              return null;
                            } else {
                              return 'لايجب ان يكون فارغ';
                            }
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(207, 255, 232, 23)),
                                borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255)),
                                borderRadius: BorderRadius.circular(10)),
                            filled: false,
                            //fillColor: Colors.amber,
                            labelText: 'بيانات المنتج ',
                            labelStyle: TextStyle(
                              color: Color.fromARGB(207, 255, 232, 23),
                              fontSize: 15,
                              fontFamily: 'NotoKufiArabic',
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          controller: w6,
                          onSaved: (val) {
                            addShop = val;
                          },
                          validator: (val) {
                            if (val!.isNotEmpty) {
                              return null;
                            } else {
                              return 'لايجب ان يكون فارغ';
                            }
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(207, 255, 232, 23)),
                                borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255)),
                                borderRadius: BorderRadius.circular(10)),
                            filled: false,
                            //fillColor: Color.fromARGB(255, 255, 255, 255),
                            labelText: 'عنوان المحل',
                            labelStyle: TextStyle(
                              color: Color.fromARGB(207, 255, 232, 23),
                              fontSize: 15,
                              fontFamily: 'NotoKufiArabic',
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          controller: w2,
                          keyboardType: TextInputType.number,
                          onSaved: (val) {
                            phoneShop = val;
                          },
                          validator: (val) {
                            if (val!.isNotEmpty) {
                              return null;
                            } else {
                              return 'لايجب ان يكون فارغ';
                            }
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(207, 255, 232, 23)),
                                borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255)),
                                borderRadius: BorderRadius.circular(10)),
                            filled: false,
                            // fillColor: Colors.amber,
                            labelText: ' رقم المحل ',
                            labelStyle: TextStyle(
                              color: Color.fromARGB(207, 255, 232, 23),
                              fontSize: 15,
                              fontFamily: 'NotoKufiArabic',
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        ButtonTheme(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: MaterialButton(
                            minWidth: double.infinity,
                            color: Color.fromARGB(207, 255, 232, 23),
                            onPressed: () async {
                              CoolAlert.show(
                                context: context,
                                type: CoolAlertType.confirm,
                                text: ".تم رفع منشورك بنجاح",
                                onConfirmBtnTap: () {
                                  w3.clear();
                                  w4.clear();
                                  w5.clear();
                                  w6.clear();
                                  setState(() {
                                    // ignore: null_check_always_fails
                                    file = null!;
                                  });
                                  // تحويل إلى الصفحة الجديدة هنا

                                  Navigator.pop(context);
                                },
                                confirmBtnText: 'موافق',
                                cancelBtnText: 'إلغاء',
                              );

                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //         builder: (context) => advs()));

                              await addAdvs();
                            },
                            child: Text(
                              'نشر',
                              style: TextStyle(
                                  fontSize: 18.0,
                                  color: Color.fromARGB(255, 3, 3, 3),
                                  fontFamily: ' ',
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            ),
          ),
        )),
      ),
    );
  }
}
