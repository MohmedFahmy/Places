import 'package:flutter/material.dart';
import 'package:places_app/models/place.dart';
import 'package:places_app/screans/places_details.dart';

class PlacesList extends StatelessWidget {
  const PlacesList({super.key, required this.places});

  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return const Center(
        child: Text(
          'No Places Add Yet',
          style: TextStyle(
              color: Color.fromARGB(255, 254, 253, 255),
              fontWeight: FontWeight.bold),
        ),
      );
    }
    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (ctx, index) => ListTile(
        leading: CircleAvatar(
          radius: 36,
          backgroundImage: FileImage(places[index].image),
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (ctx) => PlacesDetails(myplace: places[index]),
            ),
          );
        },
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              places[index].title,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            Text(
              places[index].discription,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: Theme.of(context).colorScheme.secondaryFixed,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
