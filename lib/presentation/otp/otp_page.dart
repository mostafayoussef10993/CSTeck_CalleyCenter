// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import '../../core/api_client.dart';
import '../../data/repostories/signup_repository.dart';
import '../homepage/home_page.dart';
import 'cubit/otp_cubit.dart';

class OtpPage extends StatelessWidget {
  final String email;
  final String name;
  const OtpPage({super.key, required this.email, required this.name});

  @override
  Widget build(BuildContext context) {
    final otpController = TextEditingController();

    return BlocProvider(
      create: (_) => OtpCubit(SignUpRepository(ApiClient())),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: BlocConsumer<OtpCubit, OtpState>(
              listener: (context, state) {
                if (state is OtpSuccess) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomePage(
                        userName: name,
                        email: email,
                        userId: state.userId,
                        // 🆕 رقم موبايل افتراضي
                      ),
                    ),
                  );
                } else if (state is OtpFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.error)));
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    // Logo
                    Center(
                      child: Image.asset(
                        AppImages.logo,
                        height: 60,
                        width: 228,
                      ), // بدلها بالشعار بتاعك
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Whatsapp OTP Verification",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Please ensure that the email id mentioned is valid\nas we have sent an OTP to your email.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),
                    // OTP Input
                    OtpTextField(
                      numberOfFields: 6,
                      borderColor: Colors.blue,
                      showFieldAsBox: true,
                      borderRadius: BorderRadius.circular(6),
                      onSubmit: (String code) {
                        print("OTP is => $code");
                        context.read<OtpCubit>().verifyOtp(email, code.trim());
                      },
                    ),
                    const SizedBox(height: 200),
                    // Verify Button
                    state is OtpLoading
                        ? const CircularProgressIndicator()
                        : ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            onPressed: () {
                              context.read<OtpCubit>().verifyOtp(
                                email,
                                otpController.text.trim(),
                              );
                            },
                            child: const Text("Verify"),
                          ),
                    const SizedBox(height: 15),
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Color(0xff2563EB),
                        foregroundColor: Colors.white,
                      ),

                      onPressed: () {
                        context.read<OtpCubit>().resendOtp(email);
                      },
                      child: const Text("Didn’t receive OTP? Resend OTP"),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
