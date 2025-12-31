import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:statemanagementpractice/controllers/controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child:
      Padding(padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFormField(
            controller: controller.emailController.value,
            decoration: InputDecoration(
              hintText: "Email"
            ),
          ),
          TextFormField(
            controller: controller.passwordController.value,
            decoration: InputDecoration(
                hintText: "Password"
            ),
          )

        ],
      ),)),
    );
  }
}
