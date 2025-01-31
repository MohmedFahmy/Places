import 'dart:io';
import 'package:path_provider/path_provider.dart' as syspaths;
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:places_app/models/place.dart';

class UserPlacesNotifire extends StateNotifier<List<Place>> {
  UserPlacesNotifire() : super(const []);
  Future<sql.Database> _getdatabase() async {
    final dbPath = await sql.getDatabasesPath();
    final sql.Database db = await sql.openDatabase(
      path.join(dbPath, 'places.db'),
      onCreate: (db, version) {
        return db.execute(
            'CREATE TABLE  user_places(id TEXT PRIMARY KEY, title TEXT, image TEXT, discription TEXT)');
      },
      version: 1,
    );
    return db;
  }

  Future<void> loadedplaces() async {
    final sql.Database db = await _getdatabase();
    final List<Map<String, Object?>> data = await db.query('user_places');
    final List<Place> placesData = data
        .map(
          (row) => Place(
              id: row['id'] as String,
              image: File(row['image'] as String),
              title: row['title'] as String,
              discription: row['discription'] as String),
        )
        .toList();

    state = placesData;
  }

  void addPlace(String title, File image, String discription) async {
    final Directory appDir = await syspaths.getApplicationDocumentsDirectory();
    final fileName = path.basename(image.path);
    final File copiedImage = await image.copy('${appDir.path}/$fileName');

    final newPlace =
        Place(title: title, image: copiedImage, discription: discription);

    final sql.Database db = await _getdatabase();

    db.insert('user_places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.image.path,
      'discription': newPlace.discription,
    });
    state = [newPlace, ...state];
  }
}

final userPlaceProvider =
    StateNotifierProvider<UserPlacesNotifire, List<Place>>(
  (ref) => UserPlacesNotifire(),
);
