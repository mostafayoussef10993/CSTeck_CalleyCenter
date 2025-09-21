import 'package:flutter/material.dart';
import 'package:flutterapitest/config/assets/app_images.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onHelpPressed;
  final VoidCallback? onAlarmPressed;

  const CustomAppBar({super.key, this.onHelpPressed, this.onAlarmPressed});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 2,
      titleSpacing: 0,
      title: Row(
        children: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              );
            },
          ),
          const SizedBox(width: 4),
          const Text(
            "DashBoard",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          const Spacer(),
          IconButton(
            icon: Image.asset(AppImages.help, color: Colors.black, height: 20),
            onPressed: onHelpPressed ?? () {},
          ),
          IconButton(
            icon: Image.asset(AppImages.alarm, color: Colors.black, height: 20),
            onPressed: onAlarmPressed ?? () {},
          ),
        ],
      ),
    );
  }
}
