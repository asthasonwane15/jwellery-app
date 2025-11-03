import 'package:get/get.dart';
import '../data/services/api_service.dart';
import '../data/models/product_model.dart';

class ProductController extends GetxController {
  RxList<Product> products = <Product>[].obs;
  RxList<Product> featuredProducts = <Product>[].obs;
  RxBool isLoading = false.obs;
  RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      error.value = '';
      final fetchedProducts = await ApiService.getJewelryProducts();
      products.value = fetchedProducts;
      featuredProducts.value = fetchedProducts.take(3).toList();
      isLoading.value = false;
    } catch (e) {
      error.value = e.toString();
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load products');
    }
  }
}

