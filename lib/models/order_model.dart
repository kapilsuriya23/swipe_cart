class OrderItem {
  final String productId;
  final String name;
  final double price;
  final String imageUrl;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.quantity,
  });

  factory OrderItem.fromApiJson(Map<String, dynamic> j) => OrderItem(
        productId: (j['productId'] ?? j['product_id'] ?? '').toString(),
        name: j['name'] as String,
        price: (j['price'] as num).toDouble(),
        imageUrl: (j['image_url'] ?? j['imageUrl'] ?? '') as String,
        quantity: j['quantity'] as int,
      );
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double total;
  final DateTime placedAt;
  final String status;

  const Order({
    required this.id,
    required this.items,
    required this.total,
    required this.placedAt,
    required this.status,
  });

  int get itemCount => items.fold(0, (s, i) => s + i.quantity);

  factory Order.fromApiJson(Map<String, dynamic> j) {
    final rawItems = (j['items'] ?? j['OrderItems'] ?? []) as List<dynamic>;
    return Order(
      id: j['id'].toString(),
      items: rawItems
          .map((e) => OrderItem.fromApiJson(e as Map<String, dynamic>))
          .toList(),
      total: (j['total'] as num).toDouble(),
      placedAt: DateTime.tryParse(
            (j['createdAt'] ?? j['created_at'] ?? '') as String,
          ) ??
          DateTime.now(),
      status: (j['status'] as String?) ?? 'Processing',
    );
  }
}
