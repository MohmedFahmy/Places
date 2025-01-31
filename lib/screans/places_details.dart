import 'package:flutter/material.dart';
import 'package:places_app/models/place.dart';

class PlacesDetails extends StatelessWidget {
  const PlacesDetails({super.key, required this.myplace});

  final Place myplace;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(myplace.title),
        ),
        body: Stack(
          children: [
            Image.file(
              myplace.image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            /*    Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(.5),
                      Colors.blue.withOpacity(.5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Text(
                  myplace.discription,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                )),*/
          ],
        ));
  }
}
