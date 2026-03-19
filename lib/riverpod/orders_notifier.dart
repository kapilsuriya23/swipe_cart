import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

// ── Order model ───────────────────────────────────────────────────────────────

class OrderItem {
  final Product product;
  final int quantity;

  const OrderItem({required this.product, required this.quantity});

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'quantity': quantity,
      };

  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
        product: Product.fromJson(j['product'] as Map<String, dynamic>),
        quantity: j['quantity'] as int,
      );
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double total;
  final DateTime placedAt;
  final String status; // 'Processing' | 'Shipped' | 'Delivered'

  const Order({
    required this.id,
    required this.items,
    required this.total,
    required this.placedAt,
    required this.status,
  });

  int get itemCount => items.fold(0, (s, i) => s + i.quantity);

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((i) => i.toJson()).toList(),
        'total': total,
        'placedAt': placedAt.toIso8601String(),
        'status': status,
      };

  factory Order.fromJson(Map<String, dynamic> j) => Order(
        id: j['id'] as String,
        items: (j['items'] as List<dynamic>)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (j['total'] as num).toDouble(),
        placedAt: DateTime.parse(j['placedAt'] as String),
        status: j['status'] as String,
      );
}

// ── Notifier ──────────────────────────────────────────────────────────────────

class OrdersNotifier extends Notifier<List<Order>> {
  String? _userId;

  @override
  List<Order> build() => [];

  String _key(String uid) => 'sr_orders_$uid';

  Future<void> loadForUser(String userId) async {
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(userId));
      if (raw != null) {
        final list = jsonDecode(raw) as List<dynamic>;
        state =
            list.map((e) => Order.fromJson(e as Map<String, dynamic>)).toList();
        return;
      }
    } catch (_) {}
    state = [];
  }

  void clearForSession() {
    _userId = null;
    state = [];
  }

  Future<void> placeOrder({
    required List<CartItem> cartItems,
    required double total,
  }) async {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: cartItems
          .map((c) => OrderItem(product: c.product, quantity: c.quantity))
          .toList(),
      total: total,
      placedAt: DateTime.now(),
      status: 'Processing',
    );

    state = [order, ...state]; // newest first
    await _save();
  }

  Future<void> _save() async {
    if (_userId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(state.map((o) => o.toJson()).toList());
      await prefs.setString(_key(_userId!), encoded);
    } catch (_) {}
  }
}

final ordersProvider = NotifierProvider<OrdersNotifier, List<Order>>(
  OrdersNotifier.new,
);
