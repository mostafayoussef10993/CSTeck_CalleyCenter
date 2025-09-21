import 'package:flutter/material.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppButton extends StatelessWidget {
  final String phone; // رقم الهاتف مع كود الدولة (بدون +)
  final String message; // الرسالة اللي هتتبعت
  final String label; // النص اللي هيبان على الزرار

  const WhatsAppButton({
    super.key,
    required this.phone,
    required this.message,
    this.label = "", // قيمة افتراضية
  });

  Future<void> _openWhatsApp(BuildContext context) async {
    final encodedMessage = Uri.encodeComponent(message);

    final uri = Uri.parse("whatsapp://send?phone=$phone&text=$encodedMessage");
    final fallbackUri = Uri.parse("https://wa.me/$phone?text=$encodedMessage");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(fallbackUri)) {
      await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(const SnackBar(content: Text("WhatsApp not installed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Image.asset(AppImages.whatsapp, width: 24, height: 24),
      label: Text(label),
      onPressed: () => _openWhatsApp(context),
    );
  }
}
