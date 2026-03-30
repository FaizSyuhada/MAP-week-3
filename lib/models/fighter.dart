import 'package:flutter/material.dart';

class Fighter {
  final int index;
  final String name;
  final String slug;
  final int colorValue;
  final IconData icon;

  const Fighter({
    required this.index,
    required this.name,
    required this.slug,
    required this.colorValue,
    required this.icon,
  });

  String get thumbnailUrl =>
      'https://www.smashbros.com/assets_v2/img/fighter/thumb_a/$slug.png';

  Color get color => Color(colorValue);
}
