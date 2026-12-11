
import 'package:get/get.dart';

class RegisterController extends GetxController {

  // Password Visibility
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  // Loading
  var isLoading = false.obs;

  // Toggle Password
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Toggle Confirm Password
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value =
        !isConfirmPasswordVisible.value;
  }

  // Register Function
  void register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) {

    if (name.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your full name');
      return;
    }

    if (email.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your email');
      return;
    }

    if (password.isEmpty) {
      Get.snackbar('Error', 'Please enter your password');
      return;
    }

    if (password.length < 6) {
      Get.snackbar('Error', 'Password must be at least 6 characters');
      return;
    }

    if (confirmPassword.isEmpty) {
      Get.snackbar('Error', 'Please confirm your password');
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    // Connect Register API here

    Get.snackbar(
      'Success',
      'Account created successfully',
    );
  }

  // Navigate to Login
  void goToLogin() {
    Get.offNamed('/login');
  }

  // Back Button
  void goBack() {
    Get.back();
  }
}
