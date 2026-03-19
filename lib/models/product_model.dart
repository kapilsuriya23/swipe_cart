class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl; // primary image (kept for compatibility)
  final List<String> images; // all angle images (includes imageUrl as first)
  final String description;
  final String category;
  final String brand;
  final String section;
  final List<String> colors; // available color names e.g. ['Black','White']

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

  /// All images to show: images list if provided, else fall back to imageUrl.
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

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        imageUrl: json['imageUrl'] as String,
        images: (json['images'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            [],
        description: json['description'] as String,
        category: json['category'] as String,
        brand: json['brand'] as String,
        section: (json['section'] as String?) ?? 'mens',
        colors: (json['colors'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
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

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        product: Product.fromJson(json['product'] as Map<String, dynamic>),
        quantity: json['quantity'] as int,
      );
}
