import 'package:get/get.dart';

class PasswordController extends GetxController {
  var isPasswordObscured = true.obs;

  void togglePasswordVisibility() {
    isPasswordObscured.value = !isPasswordObscured.value;
  }
}
