import 'package:flutter/material.dart';

class FriendProfile {
  final String id;
  final String name;
  final String tagline;
  final String description;
  final String previewImage;
  final String backgroundImage;
  final Color accentColor;
  final bool isPremium;

  const FriendProfile({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.previewImage,
    required this.backgroundImage,
    required this.accentColor,
    required this.isPremium,
  });
}
