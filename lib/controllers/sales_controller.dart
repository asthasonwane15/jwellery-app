import 'package:get/get.dart';
import '../core/utils/shared_preferences_helper.dart';

class SalesController extends GetxController {
  RxMap<String, int> salesData = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadSalesData();
  }

  Future<void> loadSalesData() async {
    salesData.value = await SharedPreferencesHelper.getAllSales();
  }

  Future<void> incrementSale(String productId) async {
    int currentCount = salesData[productId] ?? 0;
    salesData[productId] = currentCount + 1;
    await SharedPreferencesHelper.saveSalesCount(productId, salesData[productId]!);
    salesData.refresh();
  }

  int getSaleCount(String productId) {
    return salesData[productId] ?? 0;
  }

  List<MapEntry<String, int>> getTopSales({int limit = 4}) {
    final sorted = salesData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(limit).toList();
  }
}

