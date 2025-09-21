import 'package:flutterapitest/core/api_client.dart';
import 'package:flutterapitest/data/model/signup_model.dart';

class SignUpRepository {
  final ApiClient apiClient;
  SignUpRepository(this.apiClient);

  /// Register new user
  Future<SignUpModel> register(SignUpModel model) async {
    try {
      final response = await apiClient.post(
        "https://mock-api.calleyacd.com/api/auth/register",
        model.toJson(),
      );
      if (response["message"] == "User registered") {
        return model; // رجع نفس البيانات اللي كتبها المستخدم
      } else {
        throw Exception("Registration failed: ${response["message"]}");
      }
    } catch (e) {
      throw Exception("Error in signup: $e");
    }
  }

  /// Send OTP
  Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final response = await apiClient.post(
        "https://mock-api.calleyacd.com/api/auth/send-otp",
        {"email": email},
      );
      return response;
    } catch (e) {
      throw Exception("Error in send OTP: $e");
    }
  }

  /// Verify OTP
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final response = await apiClient.post(
        "https://mock-api.calleyacd.com/api/auth/verify-otp",
        {"email": email, "otp": otp},
      );
      return response;
    } catch (e) {
      throw Exception("Error in verify OTP: $e");
    }
  }
}
