import 'package:flutter/material.dart';

class LevelModel {
  final int number;
  final int stars;
  final bool locked;
  final List<Color> gradient;

  LevelModel({
    required this.number,
    required this.stars,
    required this.locked,
    required this.gradient,
  });
}