import 'package:get/get.dart';
import '../data/models/cart_item_model.dart';
import '../data/models/product_model.dart';

class CartController extends GetxController {
  RxList<CartItem> cartItems = <CartItem>[].obs;

  void addToCart(Product product, {int quantity = 1}) {
    final existingItemIndex = cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingItemIndex >= 0) {
      cartItems[existingItemIndex].quantity += quantity;
    } else {
      cartItems.add(CartItem(product: product, quantity: quantity));
    }
    
    Get.snackbar(
      'Success',
      '${product.title} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
    cartItems.refresh();
  }

  void removeFromCart(int index) {
    cartItems.removeAt(index);
  }

  void updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      removeFromCart(index);
    } else {
      cartItems[index].quantity = quantity;
      cartItems.refresh();
    }
  }

  double get subtotal {
    return cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  }

  double get tax => subtotal * 0.18; // 18% GST
  
  double get total => subtotal + tax;

  int get itemCount => cartItems.length;

  int get totalQuantity {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }
}

