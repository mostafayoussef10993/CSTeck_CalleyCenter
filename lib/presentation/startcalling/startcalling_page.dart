// ignore_for_file: unnecessary_to_list_in_spreads, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutterapitest/common/whatsapp_button.dart';
import 'package:flutterapitest/config/assets/app_icons.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import 'package:flutterapitest/config/assets/app_topbar.dart';
import 'package:flutterapitest/core/api_client.dart';
import 'package:flutterapitest/data/repostories/calling_list_repository.dart';
import 'package:flutterapitest/presentation/profile_settings/profile_settings_page.dart';

class StartCallingPage extends StatefulWidget {
  final String userName;
  final String email;
  final String userId;

  const StartCallingPage({
    super.key,
    required this.userName,
    required this.email,
    required this.userId,
  });

  @override
  State<StartCallingPage> createState() => _StartCallingPageState();
}

class _StartCallingPageState extends State<StartCallingPage> {
  late CallingListRepository repository;
  List<dynamic> callingLists = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    repository = CallingListRepository(ApiClient());
    _fetchLists();
  }

  Future<void> _fetchLists() async {
    setState(() => isLoading = true);
    try {
      final lists = await repository.getLists();
      setState(() {
        callingLists = lists;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error fetching lists: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ AppBar
      appBar: CustomAppBar(),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _fetchLists,
                child: ListView(
                  children: [
                    // Header Card
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xff2563EB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.white,
                            child: Image.asset(AppImages.defaultUser),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Hello ${widget.userName}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                widget.email,
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Lists from API
                    const SizedBox(height: 2),
                    SizedBox(
                      height: 300, // 👈 لازم تحدد ارتفاع يكفي الـ 3 عناصر
                      width: double.infinity,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // First container
                          Positioned(
                            top: -5,
                            left: 16,
                            right: 16,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 50,

                                color: const Color(0xff1E3365),
                                alignment: Alignment.center,
                                child: const Text(
                                  'Load number to call',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Second container
                          Positioned(
                            top: 40,
                            left: 16,
                            right: 16,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 30,
                                color: Colors.white,
                                alignment: Alignment.center,
                                child: const Text(
                                  'Visit our website to load numbers to call',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Third container (image)
                          Positioned(
                            top: 115,
                            left: 16,
                            right: 16,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SizedBox(
                                height: 250,
                                child: Image.asset(
                                  AppImages.startCall,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 60),
                    // Buttons Row
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const WhatsAppButton(
                            phone: '+91 8296435200',
                            message: 'Hello from Calley!',
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                minimumSize: const Size(double.infinity, 50),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProfileSettingsPage(
                                      userName: widget.userName,
                                      email: widget.email,
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                "Start Calling Now",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),

      // ✅ BottomNavigationBar
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomIconButton(
              assetPath: 'assets/home_image.png',
              size: 30,
              onPressed: () {},
            ),
            CustomIconButton(
              assetPath: 'assets/contact_card_image.png',
              size: 30,
              onPressed: () {},
            ),
            Container(
              color: Colors.blue,
              child: CustomIconButton(
                assetPath: 'assets/play_image.png',
                size: 30,
                onPressed: () {},
              ),
            ),
            CustomIconButton(
              assetPath: 'assets/incoming_call_image.png',
              size: 30,
              onPressed: () {},
            ),
            CustomIconButton(
              assetPath: 'assets/calender_image.png',
              size: 30,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
