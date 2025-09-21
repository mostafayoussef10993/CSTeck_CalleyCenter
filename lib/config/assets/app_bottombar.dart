// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutterapitest/config/assets/app_icons.dart';

class CommonBottomAppBar extends StatelessWidget {
  const CommonBottomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          CustomIconButton(
            assetPath: 'assets/home_image.png',
            size: 30,
            onPressed: _dummy,
          ),
          CustomIconButton(
            assetPath: 'assets/contact_card_image.png',
            size: 30,
            onPressed: _dummy,
          ),
          CustomIconButton(
            assetPath: 'assets/play_image.png',
            size: 30,
            onPressed: _dummy,
          ),
          CustomIconButton(
            assetPath: 'assets/incoming_call_image.png',
            size: 30,
            onPressed: _dummy,
          ),
          CustomIconButton(
            assetPath: 'assets/calender_image.png',
            size: 30,
            onPressed: _dummy,
          ),
        ],
      ),
    );
  }

  // دالة فاضية placeholder
  static void _dummy() {}
}
