import 'package:flutter/material.dart';
import 'package:notes_app/core/colors.dart';

class AppStyles {
  static const primary = TextStyle(color: Colors.white, fontSize: 35);
  static const hintTitle = TextStyle(color: AppColors.label, fontSize: 30);
  static const titleContent = TextStyle(
    color: AppColors.label,
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  static const content = TextStyle(color: AppColors.label, fontSize: 25);
  static const noteTitle = TextStyle(
    color: Colors.black,
    fontSize: 23,
    fontWeight: FontWeight.bold,
  );
  static const noteContent = TextStyle(color: Colors.black, fontSize: 20);
}
