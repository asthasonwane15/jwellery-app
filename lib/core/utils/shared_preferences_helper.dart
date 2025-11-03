import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static Future<void> saveSalesCount(String productId, int count) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('sales_$productId', count);
  }

  static Future<int> getSalesCount(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('sales_$productId') ?? 0;
  }

  static Future<Map<String, int>> getAllSales() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((key) => key.startsWith('sales_'));
    Map<String, int> sales = {};
    for (String key in keys) {
      String productId = key.replaceFirst('sales_', '');
      sales[productId] = prefs.getInt(key) ?? 0;
    }
    return sales;
  }
}

