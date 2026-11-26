import 'package:flutter/material.dart';

class Zone {
  final String name;
  final IconData icon;
  final String key;
  const Zone(this.name, this.icon, this.key);
}

class Item {
  final IconData icon;
  final String label;
  final String zone;
  final String clue;
  const Item(this.icon, this.label, this.zone, this.clue);
}

class Room {
  final int id;
  final String title;
  final String mystery;
  final String theme;
  final List<Zone> zones;
  final List<Item> items;
  final String story;
  const Room({
    required this.id,
    required this.title,
    required this.mystery,
    required this.theme,
    required this.zones,
    required this.items,
    required this.story,
  });

  List<Color> get colors => switch (theme) {
        'teal' => const [Color(0xFF0E2A3A), Color(0xFF1B4A5C)],
        'mint' => const [Color(0xFF123C3A), Color(0xFF2A6B5E)],
        'plum' => const [Color(0xFF2E1840), Color(0xFF4B2A5C)],
        _ => const [Color(0xFF3A2410), Color(0xFF7A4A1E)],
      };
}
