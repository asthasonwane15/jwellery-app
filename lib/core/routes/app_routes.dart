import 'package:get/get.dart';
import '../../views/splash_screen.dart';
import '../../views/home/home_page.dart';
import '../../views/product/product_details_page.dart';
import '../../views/cart/cart_page.dart';
import '../../views/profile/profile_page.dart';
import '../../views/auth/login_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String profile = '/profile';

  static List<GetPage> routes = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: home, page: () => const HomePage()),
    GetPage(name: productDetails, page: () => const ProductDetailsPage()),
    GetPage(name: cart, page: () => const CartPage()),
    GetPage(name: profile, page: () => const ProfilePage()),
  ];
}

