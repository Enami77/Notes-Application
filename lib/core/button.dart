import 'package:flutter/material.dart';
import 'package:notes_app/core/colors.dart';

class Button extends StatelessWidget {
  VoidCallback onpressed;
  IconData icon;
  Button({super.key, required this.onpressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: IconButton(
        onPressed: onpressed,
        icon: Icon(icon, color: AppColors.secondary, size: 25),
      ),
    );
  }
}
