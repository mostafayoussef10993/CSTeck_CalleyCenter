import 'package:flutter/material.dart';
import 'package:flutterapitest/presentation/signup/signup_page.dart';

class ChooseLanguagePage extends StatelessWidget {
  const ChooseLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    // اللغة المختارة دايمًا English
    const selectedLang = "English";

    final languages = {
      "English": "Hi",
      "العربية": "مرحبا",
      "Français": "Salut",
      "Deutsch": "Hallo",
      "Español": "Hola",
      "Italiano": "Ciao",
      "Português": "Olá",
      "Русский": "Привет",
      "中文": "你好",
      "日本語": "こんにちは",
      "한국어": "안녕하세요",
      "Türkçe": "Merhaba",
      "हिन्दी": "नमस्ते",
      "বাংলা": "হ্যালো",
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose Your Language"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: languages.entries.map((entry) {
                  return RadioListTile<String>(
                    title: Text(entry.key),
                    subtitle: Text(entry.value),
                    value: entry.key,
                    groupValue: selectedLang, // English دايمًا selected
                    onChanged: null, // disabled
                  );
                }).toList(),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Select",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
