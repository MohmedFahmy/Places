import 'dart:io';

import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Place {
  final String id;
  final String title;
  final String discription;
  final File image;

  Place(
      {String? id,
      required this.image,
      required this.title,
      required this.discription})
      : id = id ?? uuid.v4();
}
