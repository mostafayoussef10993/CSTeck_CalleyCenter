import 'package:flutter/material.dart';
import 'package:flutterapitest/config/assets/app_icons.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import 'package:flutterapitest/core/service_locator.dart';
import 'package:flutterapitest/data/model/signup_model.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = sl<SignUpModel>();

    return Drawer(
      child: Column(
        children: [
          // 🔹 الجزء اللي فوق (الهيدر + ليست الآيكونات)
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  height: 160,
                  child: UserAccountsDrawerHeader(
                    currentAccountPictureSize: const Size(46, 46),
                    decoration: const BoxDecoration(color: Color(0xff2563EB)),
                    accountName: Text(
                      user.name,
                      style: TextStyle(fontSize: 12),
                    ),
                    accountEmail: Text(
                      user.email,
                      style: TextStyle(fontSize: 12),
                    ),
                    currentAccountPicture: CircleAvatar(
                      child: Image.asset(AppImages.defaultUser),
                    ),
                  ),
                ),
                ListTile(
                  minTileHeight: 1,
                  minVerticalPadding: 1,

                  leading: CustomIconButton(
                    assetPath: AppImages.getStarted,
                    size: 15,
                  ),
                  title: const Text("Getting Started"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.syncData,
                    size: 15,
                  ),
                  title: const Text("Sync Data"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.gamification,
                    size: 15,
                  ),
                  title: const Text("Gamification"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.sendLogs,
                    size: 15,
                  ),
                  title: const Text("Send Logs"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.settings,
                    size: 15,
                  ),
                  title: const Text("Settings"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.helpDashboard,
                    size: 15,
                  ),
                  title: const Text("Help"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.cancelSubscription,
                    size: 15,
                  ),
                  title: const Text("Cancel Subscription"),
                  onTap: () {},
                ),
                const Divider(color: Color(0xffCBD5E1)),
                const Padding(
                  padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
                  child: Text(
                    "App Info",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2563EB),
                    ),
                  ),
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.aboutUs,
                    size: 15,
                  ),
                  title: const Text("About Us"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.privacyPolicy,
                    size: 15,
                  ),
                  title: const Text("Privacy Policy"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.version,
                    size: 15,
                  ),
                  title: const Text("Version 1.01.52"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.shareApp,
                    size: 15,
                  ),
                  title: const Text("Share App"),
                  onTap: () {},
                ),
                ListTile(
                  minTileHeight: 1,
                  leading: CustomIconButton(
                    assetPath: AppImages.logout,
                    size: 15,
                  ),
                  title: const Text("Logout"),
                  onTap: () {},
                ),
              ],
            ),
          ),

          // 🔹 البوتوم بار اللي انت عامله
        ],
      ),
    );
  }
}
