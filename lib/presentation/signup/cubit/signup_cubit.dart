// lib/features/auth/presentation/signup/cubit/signup_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterapitest/core/service_locator.dart';
import 'package:flutterapitest/data/model/signup_model.dart';
import 'package:flutterapitest/data/repostories/signup_repository.dart';
import 'package:flutterapitest/domain/usecases/set_user.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignUpRepository repository;
  final SetUserUseCase setUserUseCase; // 👈 أضفنا ده

  SignupCubit(this.repository, this.setUserUseCase) : super(SignupInitial());

  Future<void> register(
    String name,
    String email,
    String password,
    String mobile,
  ) async {
    emit(SignupLoading());

    try {
      final model = SignUpModel(
        name: name,
        email: email,
        password: password,
        mobile: mobile,
      );

      final registeredUser = await repository.register(model);

      // بعد التسجيل نبعث OTP
      final otpSent = await repository.sendOtp(registeredUser.email);

      if (otpSent["message"] == "OTP sent") {
        setUserUseCase(registeredUser);
        emit(
          SignupSuccess(
            email: registeredUser.email,
            name: registeredUser.name,
            userId: "", // السيرفر مش بيرجع ID
          ),
        );
      } else {
        emit(SignupFailure(error: "Failed to send OTP"));
      }
    } catch (e) {
      emit(SignupFailure(error: e.toString()));
    }
  }

  Future<void> verifyOtp(String email, String otp) async {
    emit(SignupLoading());
    try {
      final response = await repository.verifyOtp(email, otp);
      if (response["status"] == true) {
        final currentUser = sl<SignUpModel>();
        setUserUseCase(currentUser);

        emit(SignupVerified());
      } else {
        emit(
          SignupFailure(
            error: response["message"] ?? "OTP verification failed",
          ),
        );
      }
    } catch (e) {
      emit(SignupFailure(error: e.toString()));
    }
  }
}
