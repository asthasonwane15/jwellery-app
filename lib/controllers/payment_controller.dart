import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'cart_controller.dart';
import '../core/routes/app_routes.dart';

class PaymentController extends GetxController {
  final CartController cartController = Get.find<CartController>();
  RxBool isProcessing = false.obs;

  Future<void> processPayment(BuildContext context) async {
    isProcessing.value = true;
    
    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));
    
    // In a real app, integrate with Stripe/Razorpay/PhonePe here
    // For now, simulate a successful payment
    
    isProcessing.value = false;
    
    // Check if context is still mounted before using it
    if (!context.mounted) return;
    
    // Show success dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Payment Successful!'),
          ],
        ),
        content: Text(
          'Your order of \$${cartController.total.toStringAsFixed(2)} has been placed successfully!',
        ),
        actions: [
          TextButton(
            onPressed: () {
              cartController.cartItems.clear();
              Navigator.of(context).pop();
              Get.offAllNamed(AppRoutes.home);
              Get.snackbar(
                'Success',
                'Order placed successfully!',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

