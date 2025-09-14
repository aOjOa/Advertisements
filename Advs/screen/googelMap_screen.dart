// ignore_for_file: depend_on_referenced_packages, camel_case_types, unused_element, prefer_final_fields, prefer_collection_literals, prefer_const_constructors

import 'dart:async';
import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class mm extends StatefulWidget {
  @override
  State<mm> createState() => _mmState();
}

void inmarker(specit, specifid) async {
  var markerid = specifid;
  final MarkerId markerId = MarkerId(markerid);
  // ignore: unused_local_variable
  final Marker marker = Marker(
      markerId: markerId,
      position: LatLng(specit['local'].latitude, specit['local'].latiude),
      infoWindow: InfoWindow(title: 'shop', snippet: specifid['AddShop ']));
}

class _mmState extends State<mm> {
  Completer<GoogleMapController> _controller = Completer();
  final CameraPosition _initiPosition =
      const CameraPosition(target: LatLng(14.6863448, 44.40047), zoom: 10.0);
  var mymarkers = HashSet<Marker>();
  getMarker() async {
    FirebaseFirestore.instance.collection('AdvS').get().then((mygetdata) {
      if (mygetdata.docs.isEmpty) {
        for (int i = 0; i < mygetdata.docs.length; i++) {}
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Set<Marker> getMarker() {
      return <Marker>[
        Marker(
            markerId: MarkerId('ssssssssss'),
            position: LatLng(14.6863448, 44.40047),
            icon: BitmapDescriptor.defaultMarker,
            infoWindow: InfoWindow(title: 'Shop'))
      ].toSet();
    }

    return Scaffold(
      body: GoogleMap(
        markers: getMarker(),
        compassEnabled: false,
        myLocationEnabled: true,
        mapType: MapType.hybrid,

        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
          setState(
            () {
              mymarkers.add(
                const Marker(
                  markerId: MarkerId("1"),
                  position: LatLng(24.903623, 67.198367),
                ),
              );
            },
          );
        },
        // markers: mymarkers,
        initialCameraPosition: _initiPosition,
      ),
    );
  }
}
