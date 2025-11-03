import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/routes/app_routes.dart';
import 'home/home_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    
    Future.delayed(const Duration(seconds: 2), () {
      // Always go to login page for demo (can change to home if logged in)
      if (authController.isLoggedIn) {
        Get.offAll(() => const HomePage());
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.diamond_outlined,
              size: 100,
              color: Colors.amber.shade700,
            ),
            const SizedBox(height: 20),
            const Text(
              'Jewelry Store',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

