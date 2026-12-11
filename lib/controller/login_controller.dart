
import 'package:get/get.dart';

class LoginController extends GetxController {

  var rememberMe = true.obs;
  var isPasswordVisible = false.obs;
  var isLoading = false.obs;

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Login Function
  void login(String email, String password) {

    if (email.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your email');
      return;
    }

    if (password.isEmpty) {
      Get.snackbar('Error', 'Please enter your password');
      return;
    }

    // TODO: API authentication here

    // After successful login
    Get.offAllNamed('/home');
  }

  // Navigate to Register
  void goToSignup() {
    Get.toNamed('/register');
  }
}
