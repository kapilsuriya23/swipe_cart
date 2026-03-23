class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final List<String> images;
  final String description;
  final String category;
  final String brand;
  final String section;
  final List<String> colors;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    List<String>? images,
    required this.description,
    required this.category,
    required this.brand,
    this.section = 'mens',
    this.colors = const ['Black'],
  }) : images = images ?? const [];

  List<String> get allImages => images.isNotEmpty ? images : [imageUrl];

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Product && other.id == id);

  @override
  int get hashCode => id.hashCode;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'imageUrl': imageUrl,
        'images': images,
        'description': description,
        'category': category,
        'brand': brand,
        'section': section,
        'colors': colors,
      };

  /// From local dummy data (camelCase)
  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'].toString(),
        name: j['name'] as String,
        price: (j['price'] as num).toDouble(),
        imageUrl: j['imageUrl'] as String,
        images:
            (j['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
                [],
        description: j['description'] as String,
        category: j['category'] as String,
        brand: j['brand'] as String,
        section: (j['section'] as String?) ?? 'mens',
        colors:
            (j['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
                ['Black'],
      );

  /// From API response (snake_case fields from PostgreSQL)
  factory Product.fromApiJson(Map<String, dynamic> j) => Product(
        id: j['id'].toString(),
        name: j['name'] as String,
        price: (j['price'] as num).toDouble(),
        imageUrl: (j['image_url'] ?? j['imageUrl']) as String,
        images:
            (j['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
                [],
        description: j['description'] as String,
        category: j['category'] as String,
        brand: j['brand'] as String,
        section: (j['section'] as String?) ?? 'mens',
        colors:
            (j['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
                ['Black'],
      );
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'quantity': quantity,
      };

  factory CartItem.fromJson(Map<String, dynamic> j) => CartItem(
        product: Product.fromJson(j['product'] as Map<String, dynamic>),
        quantity: j['quantity'] as int,
      );

  /// From API cart response — { id, quantity, product: { ... } }
  factory CartItem.fromApiJson(Map<String, dynamic> j) => CartItem(
        product: Product.fromApiJson(j['product'] as Map<String, dynamic>),
        quantity: j['quantity'] as int,
      );
}
