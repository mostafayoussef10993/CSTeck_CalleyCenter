part of 'otp_cubit.dart';

abstract class OtpState {}

class OtpInitial extends OtpState {}

class OtpLoading extends OtpState {}

class OtpSuccess extends OtpState {
  final String userId; // ✅ ضفنا userId
  OtpSuccess(this.userId);
}

class OtpFailure extends OtpState {
  final String error;
  OtpFailure(this.error);
}
