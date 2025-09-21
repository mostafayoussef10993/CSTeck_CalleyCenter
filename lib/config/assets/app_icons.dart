import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final String assetPath;
  final double size;
  final VoidCallback? onPressed;

  const CustomIconButton({
    super.key,
    required this.assetPath,
    this.size = 24,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () {}, // لو مش عايز أي action
      icon: Image.asset(assetPath, width: size, height: size),
    );
  }
}
