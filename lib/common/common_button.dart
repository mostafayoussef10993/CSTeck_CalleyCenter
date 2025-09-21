import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const CommonButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: Colors.blue),
      onPressed: onTap,
    );
  }
}
