import 'package:flutterapitest/core/service_locator.dart';
import 'package:flutterapitest/data/model/signup_model.dart';

class GetUserUseCase {
  SignUpModel? call() {
    if (sl.isRegistered<SignUpModel>()) {
      return sl<SignUpModel>();
    }
    return null;
  }
}
