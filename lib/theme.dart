import 'package:flutter/material.dart';
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.purple,
  scaffoldBackgroundColor: Colors.purple[50],
  cardColor: Colors.white,
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.black),
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.deepPurple,
  scaffoldBackgroundColor: Colors.black87,
  cardColor: Colors.grey[900],
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.white),
  ),
);