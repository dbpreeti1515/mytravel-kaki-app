import 'package:flutter/material.dart';

class AppShadow {
  static final cardShadow = [
    BoxShadow(
      color: Colors.black.withAlpha((0.2 * 255).round()),
      blurRadius: 10,
      spreadRadius: 0.5,
    ),
  ];

  static final cardShadow1 = [
    BoxShadow(
      color: Colors.black.withAlpha((0.1 * 255).round()),
      blurRadius: 10,
      spreadRadius: 0.5,
    ),
  ];
}
