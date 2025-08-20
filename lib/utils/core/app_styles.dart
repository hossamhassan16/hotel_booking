import 'package:flutter/material.dart';

class AppStyles {
  static TextStyle whiteTextStyle(double size) {
    return TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w500,
      fontSize: size,
    );
  }

  static TextStyle headlineTextStyle(double size) {
    return TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: size,
    );
  }

  static TextStyle normalTextStyle(double size) {
    return TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
      fontSize: size,
    );
  }
}
