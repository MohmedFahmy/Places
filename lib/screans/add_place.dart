import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:places_app/providers/user_places.dart';
import 'package:places_app/widgets/image_input.dart';
import 'package:places_app/widgets/location_input.dart';

class AddPlace extends ConsumerStatefulWidget {
  const AddPlace({super.key});

  @override
  ConsumerState<AddPlace> createState() => _AddPlaceState();
}

class _AddPlaceState extends ConsumerState<AddPlace> {
  final _textcontroler = TextEditingController();
  final _descriptionControler = TextEditingController();
  File? _selectImage;

  _saveplace() {
    final entertitle = _textcontroler.text;
    final entersddiscription = _descriptionControler.text;

    if (entertitle.isEmpty || _selectImage == 'null') {
      return;
    }
    ref
        .read(userPlaceProvider.notifier)
        .addPlace(entertitle, _selectImage!, entersddiscription);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _textcontroler.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Place'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
              controller: _textcontroler,
            ),
            const SizedBox(
              height: 20,
            ),
            ImageInput(
              onselectimage: (File image) {
                _selectImage = image;
              },
            ),
            const SizedBox(
              height: 20,
            ),
            const LocationInput(),
            const SizedBox(
              height: 20,
            ),
            TextField(
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
              controller: _descriptionControler,
            ),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton.icon(
              onPressed: _saveplace,
              label: const Text('Add Place'),
              icon: const Icon(Icons.add),
            )
          ],
        ),
      ),
    );
  }
}
