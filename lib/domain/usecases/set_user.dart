import 'package:flutterapitest/data/model/signup_model.dart';
import 'package:flutterapitest/core/service_locator.dart';

class SetUserUseCase {
  void call(SignUpModel user) {
    if (sl.isRegistered<SignUpModel>()) {
      sl.unregister<SignUpModel>();
    }
    sl.registerSingleton<SignUpModel>(user);
  }
}
