import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repostories/signup_repository.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final SignUpRepository repository;
  OtpCubit(this.repository) : super(OtpInitial());

  Future<void> verifyOtp(String email, String otp) async {
    emit(OtpLoading());
    try {
      final response = await repository.verifyOtp(email, otp);

      if (response["message"] == "OTP Verfied") {
        // ✅ السيرفر مش بيرجع userId، فممكن تخليه فاضي
        emit(OtpSuccess(""));
      } else {
        emit(OtpFailure(response["message"] ?? "OTP verification failed"));
      }
    } catch (e) {
      emit(OtpFailure(e.toString()));
    }
  }

  Future<void> resendOtp(String email) async {
    try {
      await repository.sendOtp(email);
    } catch (e) {
      emit(OtpFailure("Failed to resend OTP"));
    }
  }
}
