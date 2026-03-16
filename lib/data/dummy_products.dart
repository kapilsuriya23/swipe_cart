import '../models/product_model.dart';

/// Dummy product data – 20 clothing items using Unsplash placeholder images.
final List<Product> dummyProducts = [
  const Product(
    id: 'p001',
    name: 'Oversized Black Tee',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
    description: 'Premium cotton oversized tee in jet black. Perfect for any casual look.',
    category: 'T-Shirts',
    brand: 'VOID',
  ),
  const Product(
    id: 'p002',
    name: 'Slim White Dress Shirt',
    price: 59.99,
    imageUrl:
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    description: 'Crisp white dress shirt with a modern slim cut. Versatile wardrobe essential.',
    category: 'Shirts',
    brand: 'PURITY',
  ),
  const Product(
    id: 'p003',
    name: 'Charcoal Hoodie',
    price: 79.99,
    imageUrl:
        'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
    description: 'Ultra-soft fleece hoodie in deep charcoal. Stay warm and minimal.',
    category: 'Hoodies',
    brand: 'VOID',
  ),
  const Product(
    id: 'p004',
    name: 'Black Slim Chinos',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
    description: 'Tailored slim-fit chinos in matte black. Office to streetwear effortlessly.',
    category: 'Pants',
    brand: 'FORM',
  ),
  const Product(
    id: 'p005',
    name: 'Monochrome Bomber',
    price: 149.99,
    imageUrl:
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    description: 'Sleek bomber jacket in all black. Understated luxury for the modern wardrobe.',
    category: 'Jackets',
    brand: 'SHADE',
  ),
  const Product(
    id: 'p006',
    name: 'White Linen Shirt',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
    description: 'Breathable linen shirt in pure white. Summer essential with timeless appeal.',
    category: 'Shirts',
    brand: 'PURITY',
  ),
  const Product(
    id: 'p007',
    name: 'Grey Knit Sweater',
    price: 99.99,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
    description: 'Fine-knit merino sweater in medium grey. Sophisticated and incredibly soft.',
    category: 'Knitwear',
    brand: 'FIBER',
  ),
  const Product(
    id: 'p008',
    name: 'Black Denim Jacket',
    price: 129.99,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
    description: 'Classic denim jacket in washed black. A layering staple for every season.',
    category: 'Jackets',
    brand: 'RAW',
  ),
  const Product(
    id: 'p009',
    name: 'Minimal Turtleneck',
    price: 75.99,
    imageUrl:
        'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    description: 'Ribbed cotton turtleneck in off-white. Clean lines, maximum impact.',
    category: 'Tops',
    brand: 'FIBER',
  ),
  const Product(
    id: 'p010',
    name: 'Wide-Leg Trousers',
    price: 109.99,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    description: 'Flowy wide-leg trousers in charcoal grey. Effortlessly elegant and comfortable.',
    category: 'Pants',
    brand: 'FORM',
  ),
  const Product(
    id: 'p011',
    name: 'Graphic Print Tee',
    price: 34.99,
    imageUrl:
        'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    description: 'Bold monochrome graphic tee. Street art meets minimal fashion.',
    category: 'T-Shirts',
    brand: 'VOID',
  ),
  const Product(
    id: 'p012',
    name: 'Black Parka Coat',
    price: 249.99,
    imageUrl:
        'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    description: 'Heavy-duty parka in matte black. Warmth without compromising on style.',
    category: 'Coats',
    brand: 'SHADE',
  ),
  const Product(
    id: 'p013',
    name: 'Cotton Polo Shirt',
    price: 54.99,
    imageUrl:
        'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
    description: 'Pique cotton polo in crisp white. Understated elegance for casual occasions.',
    category: 'Polo',
    brand: 'PURITY',
  ),
  const Product(
    id: 'p014',
    name: 'Jogger Sweatpants',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    description: 'Tapered joggers in heather grey. Comfort meets clean aesthetic.',
    category: 'Pants',
    brand: 'VOID',
  ),
  const Product(
    id: 'p015',
    name: 'Structured Blazer',
    price: 199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    description: 'Tailored single-button blazer in midnight black. Power dressing, simplified.',
    category: 'Blazers',
    brand: 'FORM',
  ),
  const Product(
    id: 'p016',
    name: 'Zip-Up Cardigan',
    price: 84.99,
    imageUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    description: 'Merino zip-up cardigan in pale grey. Layering perfection for the minimalist.',
    category: 'Knitwear',
    brand: 'FIBER',
  ),
  const Product(
    id: 'p017',
    name: 'Raw Hem Jeans',
    price: 119.99,
    imageUrl:
        'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
    description: 'Slim-fit black denim with raw hem detail. Edgy yet refined.',
    category: 'Jeans',
    brand: 'RAW',
  ),
  const Product(
    id: 'p018',
    name: 'Mock-Neck Longsleeve',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    description: 'Soft stretch mock-neck in all black. The ultimate minimalist base layer.',
    category: 'Tops',
    brand: 'VOID',
  ),
  const Product(
    id: 'p019',
    name: 'Linen Trousers',
    price: 94.99,
    imageUrl:
        'https://images.unsplash.com/photo-1600717535275-0b18ede2f7fc?w=600&q=80',
    description: 'Relaxed-fit linen trousers in natural white. Effortless summer dressing.',
    category: 'Pants',
    brand: 'PURITY',
  ),
  const Product(
    id: 'p020',
    name: 'Oversized Trench Coat',
    price: 299.99,
    imageUrl:
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=600&q=80',
    description: 'Oversized double-breasted trench in ivory. The statement outer layer.',
    category: 'Coats',
    brand: 'SHADE',
  ),
];
