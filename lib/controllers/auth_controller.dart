import 'package:get/get.dart';
import '../core/routes/app_routes.dart';

class AuthController extends GetxController {
  // Mock user for demo - Firebase removed temporarily
  Rx<Map<String, dynamic>?> user = Rx<Map<String, dynamic>?>(null);
  RxBool isLoading = false.obs;


  Future<bool> signInWithGoogle() async {
    try {
      isLoading.value = true;
      // Simulate sign in delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock user data
      user.value = {
        'displayName': 'Demo User',
        'email': 'demo@jewelrystore.com',
        'photoURL': null,
      };
      
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.home);
      Get.snackbar('Success', 'Signed in as Demo User');
      return true;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to sign in: $e.toString()');
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      user.value = null;
      Get.offAllNamed(AppRoutes.login);
      Get.snackbar('Success', 'Signed out successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign out: $e.toString()');
    }
  }

  bool get isLoggedIn => user.value != null;
}

