import '../models/product_model.dart';

/// Full product list with section tags for category filtering.
/// Each product has a [section] field: 'mens', 'womens', 'boys', 'girls',
/// 'footwear', or 'accessories'.
final List<Product> dummyProducts = [
  // ── MENS ──────────────────────────────────────────────────────────────────
  const Product(
    id: 'p001',
    name: 'Oversized Black Tee',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
    description: 'Premium cotton oversized tee in jet black.',
    category: 'T-Shirts',
    brand: 'VOID',
    section: 'mens',
  ),
  const Product(
    id: 'p002',
    name: 'Slim White Dress Shirt',
    price: 59.99,
    imageUrl:
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    description: 'Crisp white dress shirt with a modern slim cut.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'mens',
  ),
  const Product(
    id: 'p003',
    name: 'Charcoal Hoodie',
    price: 79.99,
    imageUrl:
        'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
    description: 'Ultra-soft fleece hoodie in deep charcoal.',
    category: 'Hoodies',
    brand: 'VOID',
    section: 'mens',
  ),
  const Product(
    id: 'p004',
    name: 'Black Slim Chinos',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
    description: 'Tailored slim-fit chinos in matte black.',
    category: 'Pants',
    brand: 'FORM',
    section: 'mens',
  ),
  const Product(
    id: 'p005',
    name: 'Monochrome Bomber',
    price: 149.99,
    imageUrl:
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    description: 'Sleek bomber jacket in all black.',
    category: 'Jackets',
    brand: 'SHADE',
    section: 'mens',
  ),
  const Product(
    id: 'p015',
    name: 'Structured Blazer',
    price: 199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    description: 'Tailored single-button blazer in midnight black.',
    category: 'Blazers',
    brand: 'FORM',
    section: 'mens',
  ),
  const Product(
    id: 'p017',
    name: 'Raw Hem Jeans',
    price: 119.99,
    imageUrl:
        'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
    description: 'Slim-fit black denim with raw hem detail.',
    category: 'Jeans',
    brand: 'RAW',
    section: 'mens',
  ),
  const Product(
    id: 'p018',
    name: 'Mock-Neck Longsleeve',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    description: 'Soft stretch mock-neck in all black.',
    category: 'Tops',
    brand: 'VOID',
    section: 'mens',
  ),

  // ── WOMENS ────────────────────────────────────────────────────────────────
  const Product(
    id: 'p006',
    name: 'White Linen Shirt',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
    description: 'Breathable linen shirt in pure white.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'womens',
  ),
  const Product(
    id: 'p007',
    name: 'Grey Knit Sweater',
    price: 99.99,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
    description: 'Fine-knit merino sweater in medium grey.',
    category: 'Knitwear',
    brand: 'FIBER',
    section: 'womens',
  ),
  const Product(
    id: 'p009',
    name: 'Minimal Turtleneck',
    price: 75.99,
    imageUrl:
        'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    description: 'Ribbed cotton turtleneck in off-white.',
    category: 'Tops',
    brand: 'FIBER',
    section: 'womens',
  ),
  const Product(
    id: 'p010',
    name: 'Wide-Leg Trousers',
    price: 109.99,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    description: 'Flowy wide-leg trousers in charcoal grey.',
    category: 'Pants',
    brand: 'FORM',
    section: 'womens',
  ),
  const Product(
    id: 'p016',
    name: 'Zip-Up Cardigan',
    price: 84.99,
    imageUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    description: 'Merino zip-up cardigan in pale grey.',
    category: 'Knitwear',
    brand: 'FIBER',
    section: 'womens',
  ),
  const Product(
    id: 'p019',
    name: 'Linen Trousers',
    price: 94.99,
    imageUrl:
        'https://images.unsplash.com/photo-1600717535275-0b18ede2f7fc?w=600&q=80',
    description: 'Relaxed-fit linen trousers in natural white.',
    category: 'Pants',
    brand: 'PURITY',
    section: 'womens',
  ),
  const Product(
    id: 'p020',
    name: 'Oversized Trench Coat',
    price: 299.99,
    imageUrl:
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=600&q=80',
    description: 'Oversized double-breasted trench in ivory.',
    category: 'Coats',
    brand: 'SHADE',
    section: 'womens',
  ),
  const Product(
    id: 'pw01',
    name: 'Floral Wrap Dress',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
    description: 'Elegant wrap dress with subtle floral print.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'womens',
  ),
  const Product(
    id: 'pw02',
    name: 'High-Waist Leggings',
    price: 49.99,
    imageUrl:
        'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
    description: 'Sculpting high-waist leggings in matte black.',
    category: 'Activewear',
    brand: 'FLEX',
    section: 'womens',
  ),

  // ── BOYS ──────────────────────────────────────────────────────────────────
  const Product(
    id: 'pb01',
    name: 'Boys Graphic Tee',
    price: 19.99,
    imageUrl:
        'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
    description: 'Fun graphic tee for active boys.',
    category: 'T-Shirts',
    brand: 'KIDZ',
    section: 'boys',
  ),
  const Product(
    id: 'pb02',
    name: 'Boys Cargo Shorts',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
    description: 'Durable cargo shorts with plenty of pockets.',
    category: 'Shorts',
    brand: 'KIDZ',
    section: 'boys',
  ),
  const Product(
    id: 'pb03',
    name: 'Boys Denim Jacket',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
    description: 'Classic denim jacket sized for boys.',
    category: 'Jackets',
    brand: 'MINI',
    section: 'boys',
  ),
  const Product(
    id: 'pb04',
    name: 'Boys Jogger Set',
    price: 39.99,
    imageUrl:
        'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    description: 'Matching hoodie and jogger set for comfort.',
    category: 'Sets',
    brand: 'KIDZ',
    section: 'boys',
  ),
  const Product(
    id: 'pb05',
    name: 'Boys Polo Shirt',
    price: 24.99,
    imageUrl:
        'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
    description: 'Smart pique polo in classic white.',
    category: 'Polo',
    brand: 'MINI',
    section: 'boys',
  ),

  // ── GIRLS ─────────────────────────────────────────────────────────────────
  const Product(
    id: 'pg01',
    name: 'Girls Ruffle Dress',
    price: 34.99,
    imageUrl:
        'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    description: 'Sweet ruffle dress in soft pastel tones.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'girls',
  ),
  const Product(
    id: 'pg02',
    name: 'Girls Denim Skirt',
    price: 27.99,
    imageUrl:
        'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=600&q=80',
    description: 'A-line denim skirt with button-front detail.',
    category: 'Skirts',
    brand: 'MINI',
    section: 'girls',
  ),
  const Product(
    id: 'pg03',
    name: 'Girls Floral Blouse',
    price: 22.99,
    imageUrl:
        'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    description: 'Light floral blouse with tie waist.',
    category: 'Tops',
    brand: 'BLOOM',
    section: 'girls',
  ),
  const Product(
    id: 'pg04',
    name: 'Girls Legging Set',
    price: 32.99,
    imageUrl:
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    description: 'Comfortable legging and top set for everyday wear.',
    category: 'Sets',
    brand: 'FLEX',
    section: 'girls',
  ),
  const Product(
    id: 'pg05',
    name: 'Girls Hoodie',
    price: 36.99,
    imageUrl:
        'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    description: 'Cosy zip-up hoodie in light pink.',
    category: 'Hoodies',
    brand: 'KIDZ',
    section: 'girls',
  ),

  // ── FOOTWEAR ──────────────────────────────────────────────────────────────
  const Product(
    id: 'pf01',
    name: 'White Leather Sneakers',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    description: 'Clean white leather sneakers. A timeless classic.',
    category: 'Sneakers',
    brand: 'SOLE',
    section: 'footwear',
  ),
  const Product(
    id: 'pf02',
    name: 'Black Chelsea Boots',
    price: 139.99,
    imageUrl:
        'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
    description: 'Sleek Chelsea boots in genuine leather.',
    category: 'Boots',
    brand: 'SOLE',
    section: 'footwear',
  ),
  const Product(
    id: 'pf03',
    name: 'Running Shoes',
    price: 109.99,
    imageUrl:
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
    description: 'Lightweight performance running shoes.',
    category: 'Sports',
    brand: 'STRIDE',
    section: 'footwear',
  ),
  const Product(
    id: 'pf04',
    name: 'Suede Loafers',
    price: 119.99,
    imageUrl:
        'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    description: 'Soft suede loafers in charcoal grey.',
    category: 'Loafers',
    brand: 'SOLE',
    section: 'footwear',
  ),
  const Product(
    id: 'pf05',
    name: 'Sandals',
    price: 49.99,
    imageUrl:
        'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    description: 'Minimalist leather sandals for warm days.',
    category: 'Sandals',
    brand: 'STRIDE',
    section: 'footwear',
  ),

  // ── ACCESSORIES ───────────────────────────────────────────────────────────
  const Product(
    id: 'pa01',
    name: 'Leather Belt',
    price: 39.99,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    description: 'Full-grain leather belt with matte buckle.',
    category: 'Belts',
    brand: 'FORM',
    section: 'accessories',
  ),
  const Product(
    id: 'pa02',
    name: 'Canvas Tote Bag',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    description: 'Heavyweight canvas tote in natural beige.',
    category: 'Bags',
    brand: 'CARRY',
    section: 'accessories',
  ),
  const Product(
    id: 'pa03',
    name: 'Wool Beanie',
    price: 24.99,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
    description: 'Ribbed wool beanie in charcoal grey.',
    category: 'Hats',
    brand: 'FIBER',
    section: 'accessories',
  ),
  const Product(
    id: 'pa04',
    name: 'Silver Watch',
    price: 199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    description: 'Minimalist silver watch with mesh strap.',
    category: 'Watches',
    brand: 'TICK',
    section: 'accessories',
  ),
  const Product(
    id: 'pa05',
    name: 'Aviator Sunglasses',
    price: 59.99,
    imageUrl:
        'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
    description: 'Classic gold-frame aviator sunglasses.',
    category: 'Eyewear',
    brand: 'SHADE',
    section: 'accessories',
  ),
  const Product(
    id: 'pa06',
    name: 'Leather Wallet',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
    description: 'Slim bifold wallet in full-grain leather.',
    category: 'Wallets',
    brand: 'FORM',
    section: 'accessories',
  ),

  // Kept from original for home swipe deck
  const Product(
    id: 'p008',
    name: 'Black Denim Jacket',
    price: 129.99,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
    description: 'Classic denim jacket in washed black.',
    category: 'Jackets',
    brand: 'RAW',
    section: 'mens',
  ),
  const Product(
    id: 'p011',
    name: 'Graphic Print Tee',
    price: 34.99,
    imageUrl:
        'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    description: 'Bold monochrome graphic tee.',
    category: 'T-Shirts',
    brand: 'VOID',
    section: 'mens',
  ),
  const Product(
    id: 'p012',
    name: 'Black Parka Coat',
    price: 249.99,
    imageUrl:
        'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    description: 'Heavy-duty parka in matte black.',
    category: 'Coats',
    brand: 'SHADE',
    section: 'mens',
  ),
  const Product(
    id: 'p013',
    name: 'Cotton Polo Shirt',
    price: 54.99,
    imageUrl:
        'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
    description: 'Pique cotton polo in crisp white.',
    category: 'Polo',
    brand: 'PURITY',
    section: 'mens',
  ),
  const Product(
    id: 'p014',
    name: 'Jogger Sweatpants',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    description: 'Tapered joggers in heather grey.',
    category: 'Pants',
    brand: 'VOID',
    section: 'mens',
  ),
];
