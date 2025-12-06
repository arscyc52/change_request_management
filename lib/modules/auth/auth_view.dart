import 'package:change_request_management/core/global%20widgets/mbutton.dart';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 500,
                child: Column(
                  children: [
                    Container(
                      color: AppColors.primary,
                      width: double.infinity,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              top: 15,
                              bottom: 15,
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/vrg_logo_small.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          const Text(
                            'Change Request Form Management',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Form(
                      key: controller.formKey,
                      child: Container(
                        color: AppColors.secondary,
                        width: double.infinity,
                        child: Column(
                          children: [
                            const SizedBox(height: 80),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  } else if (!GetUtils.isEmail(value)) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                                controller: controller.emailController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Email',
                                  contentPadding: EdgeInsets.only(left: 10),
                                  fillColor: Color(0xFFD9D9D9),
                                  filled: true,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  return null;
                                },
                                controller: controller.passwordController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Password',
                                  contentPadding: EdgeInsets.only(left: 10),
                                  fillColor: Color(0xFFD9D9D9),
                                  filled: true,
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            Obx(
                              () => MButton(
                                bgcolor: AppColors.primary,
                                fgcolor: AppColors.white,
                                function: controller.login,
                                title: 'Login',
                                isLoading: controller.isloading.value,
                              ),
                            ),
                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
