import 'package:change_request_management/core/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final username = ''.obs;

  final formKey = GlobalKey<FormState>();

  final supabase = Supabase.instance.client;

  final isloading = false.obs;

  @override
  void onClose() {
    emailController.clear();
    passwordController.clear();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void login() async {
    // Get.offAndToNamed('/home');
    isloading.value = true;
    try {
      if (!formKey.currentState!.validate()) {
        return;
      }
      final AuthResponse res = await supabase.auth.signInWithPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      final User? user = res.user;

      if (user!.aud == 'authenticated') {
        isloading.value = false;
        StorageService.saveUsername(
          user.email!.replaceAll('@a.com', '').replaceAll('@vrgworld.com', ''),
        );
        Get.offAndToNamed('/home');
      }
    } catch (e) {
      debugPrint(e.toString());
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
    } finally {
      isloading.value = false;
    }
  }

  void logout() {
    StorageService.clearStorage();
    Get.offAllNamed('/login');
  }
}
