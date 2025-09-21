part of 'signup_cubit.dart';

abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final String email;
  final String name;
  final String userId; // 🆕

  SignupSuccess({
    required this.email,
    required this.name,
    required this.userId,
  });
}

class SignupVerified extends SignupState {}

class SignupFailure extends SignupState {
  final String error;
  SignupFailure({required this.error});
}
