import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/api_client.dart';
import '../models/order_model.dart';
import '../models/address_model.dart';

export '../models/order_model.dart';

class OrdersNotifier extends Notifier<List<Order>> {
  @override
  List<Order> build() => [];

  Future<void> loadForUser(String userId) async {
    try {
      final data = await ApiClient.get('/orders');
      state = _parseOrders(data);
    } catch (_) {
      state = [];
    }
  }

  void clearForSession() => state = [];

  Future<void> placeOrder({
    required Address address,
    required String paymentMethod,
  }) async {
    try {
      await ApiClient.post('/orders', {
        'address': {
          'fullName': address.fullName,
          'phone': address.phone,
          'line1': address.line1,
          'line2': address.line2,
          'city': address.city,
          'state': address.state,
          'postalCode': address.postalCode,
          'country': address.country,
        },
        'paymentMethod': paymentMethod,
      });
      final data = await ApiClient.get('/orders');
      state = _parseOrders(data);
    } catch (_) {}
  }

  List<Order> _parseOrders(Map<String, dynamic> data) {
    final list = data['orders'] as List<dynamic>? ?? [];
    return list
        .map((e) => Order.fromApiJson(e as Map<String, dynamic>))
        .toList();
  }
}

final ordersProvider = NotifierProvider<OrdersNotifier, List<Order>>(
  OrdersNotifier.new,
);
