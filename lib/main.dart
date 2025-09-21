import 'package:flutter/material.dart';
import 'package:flutterapitest/core/service_locator.dart';
import 'package:flutterapitest/presentation/choose_language/choose_language.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // مهم جداً
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ChooseLanguagePage(), // هنا بيبدأ أول صفحة
    );
  }
}
