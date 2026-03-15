import 'api_client.dart';
import '../models/shop_item.dart';

class ShopService {
  static Future<List<ShopItem>> getItems({String? slot}) async {
    final queryParams = slot != null ? {'slot': slot} : null;
    final res = await ApiClient.instance.get(
      '/shop/items',
      queryParameters: queryParams,
    );
    final list = res.data as List<dynamic>;
    return list
        .map((e) => ShopItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Map<String, dynamic>> purchase(String itemId) async {
    final res = await ApiClient.instance.post(
      '/shop/purchase',
      data: {'itemId': itemId},
    );
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> equip(String itemId) async {
    final res = await ApiClient.instance.post(
      '/shop/equip',
      data: {'itemId': itemId},
    );
    return res.data as Map<String, dynamic>;
  }
}
