import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:location/location.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key});

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  bool _isgettingCurentLocation = false;
  void _slectedCurentLocation() async {
    Location location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData locationData;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }
    setState(() {
      _isgettingCurentLocation = true;
    });

    locationData = await location.getLocation();
    log(locationData.latitude.toString());
    log(locationData.longitude.toString());
    setState(() {
      _isgettingCurentLocation = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget prevueContent = const Text(
      'No Location Selected Yet',
      textAlign: TextAlign.center,
      style: TextStyle(color: Color.fromARGB(255, 129, 85, 165)),
    );
    if (_isgettingCurentLocation) {
      prevueContent = const Center(
        child: CircularProgressIndicator(),
      );
    }
    return Column(
      children: [
        Container(
          height: 140,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
            ),
          ),
          child: prevueContent,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
                onPressed: _slectedCurentLocation,
                icon: const Icon(Icons.location_on),
                label: const Text(
                  'Git Your Location',
                  style: TextStyle(color: Color.fromARGB(255, 129, 85, 165)),
                )),
            TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.map),
                label: const Text(
                  'Select On Map',
                  style: TextStyle(color: Color.fromARGB(255, 129, 85, 165)),
                ))
          ],
        )
      ],
    );
  }
}
