# Places

A Flutter app for saving places you have visited: add a place with a photo and its location, browse the list, open one for the details. Everything is stored on the device, there is no backend.

> The code lives on the `master` branch. `main` only holds this README.

## What's in it

- **Places list** of everything you have saved, each with its image and address.
- **Add place**: take or pick a photo with `image_picker`, and pick the location with the `location` package.
- **Place details** screen.
- Saved places survive a restart: they live in a local SQLite database through `sqflite`, and the images are copied into the app's own storage with `path_provider`.

## How it's built

- `flutter_riverpod` for state: `lib/providers/user_places.dart` is the provider that reads and writes places, and the widgets watch it.
- `lib/models/place.dart` is the model, `lib/screans/` the three screens, `lib/widgets/` the image and location pickers and the list.
- Dark theme built from a `ColorScheme`, with `google_fonts` for the typography.

## Run it

```bash
flutter pub get
flutter run
```

The camera, the gallery and the location permission are requested at runtime, so run it on a device or an emulator with those services enabled.
