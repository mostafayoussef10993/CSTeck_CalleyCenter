import 'package:flutter/material.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../common/whatsapp_button.dart';
import '../startcalling/startcalling_page.dart';

class HomePage extends StatefulWidget {
  final String userName;
  final String email;
  final String userId;
  // 🆕 رقم موبايل افتراضي
  const HomePage({
    super.key,
    required this.userName,
    required this.email,
    required this.userId, // 🆕 رقم موبايل افتراضي
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();
    _youtubeController = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(
        "https://www.youtube.com/watch?v=bP4U-L4EHcg",
      )!,
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 25),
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
                      const Text(
                        "Calley Personal",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Instructions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                clipBehavior: Clip.none,

                children: [
                  // The top container (background text box)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),

                    child: Center(
                      child: Container(
                        width: 330,
                        height: 100,
                        padding: const EdgeInsets.all(16),
                        color: const Color(0xff1E3365),
                        child: const Text(
                          "If you are here for the first time then ensure that "
                          "you have uploaded the list to call from Calley Web "
                          "Panel hosted on https://app.getcalley.com",

                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ),

                  // Video overlapping from top of container
                  Positioned(
                    top: 90, // الفيديو يدخل جزء من فوق
                    left: 16,
                    right: 16,

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: YoutubePlayer(
                        controller: _youtubeController,
                        showVideoProgressIndicator: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Buttons Row
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const WhatsAppButton(
                    phone: '+91 8296435200',
                    message: 'Hello from Calley!',
                  ), // من الملف common/whatsapp_button.dart
                  const SizedBox(width: 12),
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
                            builder: (_) => StartCallingPage(
                              userName: widget.userName,
                              email: widget.email,
                              userId: widget.userId,
                              // 🆕 رقم موبايل افتراضي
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
    );
  }
}
