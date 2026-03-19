import '../models/product_model.dart';

final List<Product> dummyProducts = [
  // ── MENS ──────────────────────────────────────────────────────────────────
  const Product(
    id: 'p001',
    name: 'Oversized Black Tee',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
      'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    ],
    description:
        'Premium cotton oversized tee in jet black. Relaxed fit, drop shoulder. Perfect for any casual look.',
    category: 'T-Shirts',
    brand: 'VOID',
    section: 'mens',
    colors: ['Black', 'White', 'Grey'],
  ),
  const Product(
    id: 'p002',
    name: 'Slim White Dress Shirt',
    price: 59.99,
    imageUrl:
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    ],
    description:
        'Crisp white dress shirt with a modern slim cut. Versatile wardrobe essential for office or evening.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'mens',
    colors: ['White', 'Light Blue', 'Black'],
  ),
  const Product(
    id: 'p003',
    name: 'Charcoal Hoodie',
    price: 79.99,
    imageUrl:
        'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
      'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    ],
    description:
        'Ultra-soft fleece hoodie in deep charcoal. Kangaroo pocket, adjustable drawstring. Stay warm and minimal.',
    category: 'Hoodies',
    brand: 'VOID',
    section: 'mens',
    colors: ['Charcoal', 'Black', 'Navy'],
  ),
  const Product(
    id: 'p004',
    name: 'Black Slim Chinos',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    ],
    description:
        'Tailored slim-fit chinos in matte black. Stretch fabric for comfort. Office to streetwear effortlessly.',
    category: 'Pants',
    brand: 'FORM',
    section: 'mens',
    colors: ['Black', 'Khaki', 'Navy'],
  ),
  const Product(
    id: 'p005',
    name: 'Monochrome Bomber',
    price: 149.99,
    imageUrl:
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
      'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    ],
    description:
        'Sleek bomber jacket in all black. Ribbed cuffs and hem, zip front. Understated luxury for the modern wardrobe.',
    category: 'Jackets',
    brand: 'SHADE',
    section: 'mens',
    colors: ['Black', 'Olive', 'Navy'],
  ),
  const Product(
    id: 'p015',
    name: 'Structured Blazer',
    price: 199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
    ],
    description:
        'Tailored single-button blazer in midnight black. Power dressing, simplified. Italian wool blend.',
    category: 'Blazers',
    brand: 'FORM',
    section: 'mens',
    colors: ['Black', 'Charcoal', 'Navy'],
  ),
  const Product(
    id: 'p017',
    name: 'Raw Hem Jeans',
    price: 119.99,
    imageUrl:
        'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
    ],
    description:
        'Slim-fit black denim with raw hem detail. Edgy yet refined. 98% cotton 2% elastane.',
    category: 'Jeans',
    brand: 'RAW',
    section: 'mens',
    colors: ['Black', 'Dark Wash', 'Light Wash'],
  ),
  const Product(
    id: 'p018',
    name: 'Mock-Neck Longsleeve',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    ],
    description:
        'Soft stretch mock-neck in all black. The ultimate minimalist base layer. Machine washable.',
    category: 'Tops',
    brand: 'VOID',
    section: 'mens',
    colors: ['Black', 'White', 'Grey'],
  ),

  // ── WOMENS ────────────────────────────────────────────────────────────────
  const Product(
    id: 'p006',
    name: 'White Linen Shirt',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    ],
    description:
        'Breathable linen shirt in pure white. Relaxed fit, roll-up sleeves. Summer essential with timeless appeal.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'womens',
    colors: ['White', 'Beige', 'Sage'],
  ),
  const Product(
    id: 'p007',
    name: 'Grey Knit Sweater',
    price: 99.99,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
      'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    ],
    description:
        'Fine-knit merino sweater in medium grey. Sophisticated and incredibly soft. Dry clean recommended.',
    category: 'Knitwear',
    brand: 'FIBER',
    section: 'womens',
    colors: ['Grey', 'Cream', 'Black'],
  ),
  const Product(
    id: 'p009',
    name: 'Minimal Turtleneck',
    price: 75.99,
    imageUrl:
        'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
      'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
      'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    ],
    description:
        'Ribbed cotton turtleneck in off-white. Clean lines, maximum impact. Pairs with everything.',
    category: 'Tops',
    brand: 'FIBER',
    section: 'womens',
    colors: ['Off-White', 'Black', 'Camel'],
  ),
  const Product(
    id: 'p010',
    name: 'Wide-Leg Trousers',
    price: 109.99,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
      'https://images.unsplash.com/photo-1600717535275-0b18ede2f7fc?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
    ],
    description:
        'Flowy wide-leg trousers in charcoal grey. Effortlessly elegant and comfortable. High-waist fit.',
    category: 'Pants',
    brand: 'FORM',
    section: 'womens',
    colors: ['Charcoal', 'Black', 'Ivory'],
  ),
  const Product(
    id: 'pw01',
    name: 'Floral Wrap Dress',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
      'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    ],
    description:
        'Elegant wrap dress with subtle floral print. V-neck, midi length. Perfect for summer events.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'womens',
    colors: ['Floral', 'Black', 'Navy'],
  ),
  const Product(
    id: 'pw02',
    name: 'High-Waist Leggings',
    price: 49.99,
    imageUrl:
        'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    ],
    description:
        'Sculpting high-waist leggings in matte black. 4-way stretch, squat-proof. Perfect for workouts or daily wear.',
    category: 'Activewear',
    brand: 'FLEX',
    section: 'womens',
    colors: ['Black', 'Navy', 'Burgundy'],
  ),

  // ── BOYS ──────────────────────────────────────────────────────────────────
  const Product(
    id: 'pb01',
    name: 'Boys Graphic Tee',
    price: 19.99,
    imageUrl:
        'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    ],
    description:
        'Fun graphic tee for active boys. Soft cotton, pre-shrunk. Available in multiple prints.',
    category: 'T-Shirts',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['White', 'Black', 'Blue'],
  ),
  const Product(
    id: 'pb02',
    name: 'Boys Cargo Shorts',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    ],
    description:
        'Durable cargo shorts with plenty of pockets. Adjustable waistband, reinforced knees.',
    category: 'Shorts',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['Khaki', 'Black', 'Grey'],
  ),
  const Product(
    id: 'pb03',
    name: 'Boys Denim Jacket',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    ],
    description:
        'Classic denim jacket sized for boys. Button front, chest pockets. A wardrobe staple.',
    category: 'Jackets',
    brand: 'MINI',
    section: 'boys',
    colors: ['Blue Denim', 'Black', 'Light Wash'],
  ),
  const Product(
    id: 'pb04',
    name: 'Boys Jogger Set',
    price: 39.99,
    imageUrl:
        'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    ],
    description:
        'Matching hoodie and jogger set for comfort. Soft fleece, elasticated waist. Great for school or play.',
    category: 'Sets',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['Grey', 'Navy', 'Black'],
  ),
  const Product(
    id: 'pb05',
    name: 'Boys Polo Shirt',
    price: 24.99,
    imageUrl:
        'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
      'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    ],
    description:
        'Smart pique polo in classic white. Perfect for school or casual outings.',
    category: 'Polo',
    brand: 'MINI',
    section: 'boys',
    colors: ['White', 'Navy', 'Red'],
  ),

  // ── GIRLS ─────────────────────────────────────────────────────────────────
  const Product(
    id: 'pg01',
    name: 'Girls Ruffle Dress',
    price: 34.99,
    imageUrl:
        'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
      'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
      'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    ],
    description:
        'Sweet ruffle dress in soft pastel tones. Comfortable cotton blend. Perfect for parties or everyday.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'girls',
    colors: ['Pink', 'Lilac', 'Yellow'],
  ),
  const Product(
    id: 'pg02',
    name: 'Girls Denim Skirt',
    price: 27.99,
    imageUrl:
        'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=600&q=80',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
      'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
    ],
    description:
        'A-line denim skirt with button-front detail. Adjustable waist, knee length.',
    category: 'Skirts',
    brand: 'MINI',
    section: 'girls',
    colors: ['Light Denim', 'Dark Denim', 'White'],
  ),
  const Product(
    id: 'pg03',
    name: 'Girls Floral Blouse',
    price: 22.99,
    imageUrl:
        'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    ],
    description:
        'Light floral blouse with tie waist. Breathable fabric, relaxed fit.',
    category: 'Tops',
    brand: 'BLOOM',
    section: 'girls',
    colors: ['Floral Pink', 'Floral Blue', 'White'],
  ),
  const Product(
    id: 'pg04',
    name: 'Girls Legging Set',
    price: 32.99,
    imageUrl:
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
      'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    ],
    description:
        'Comfortable legging and top set for everyday wear. Soft jersey fabric.',
    category: 'Sets',
    brand: 'FLEX',
    section: 'girls',
    colors: ['Pink', 'Purple', 'Black'],
  ),
  const Product(
    id: 'pg05',
    name: 'Girls Hoodie',
    price: 36.99,
    imageUrl:
        'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    ],
    description:
        'Cosy zip-up hoodie in light pink. Soft fleece lining, kangaroo pocket.',
    category: 'Hoodies',
    brand: 'KIDZ',
    section: 'girls',
    colors: ['Pink', 'Lilac', 'White'],
  ),

  // ── FOOTWEAR ──────────────────────────────────────────────────────────────
  const Product(
    id: 'pf01',
    name: 'White Leather Sneakers',
    price: 89.99,
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    ],
    description:
        'Clean white leather sneakers. Cushioned insole, rubber sole. A timeless classic.',
    category: 'Sneakers',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['White', 'Black', 'Grey'],
  ),
  const Product(
    id: 'pf02',
    name: 'Black Chelsea Boots',
    price: 139.99,
    imageUrl:
        'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    ],
    description:
        'Sleek Chelsea boots in genuine leather. Elastic side panels, stacked heel. All-season staple.',
    category: 'Boots',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['Black', 'Brown', 'Tan'],
  ),
  const Product(
    id: 'pf03',
    name: 'Running Shoes',
    price: 109.99,
    imageUrl:
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    ],
    description:
        'Lightweight performance running shoes. Breathable mesh upper, responsive foam sole.',
    category: 'Sports',
    brand: 'STRIDE',
    section: 'footwear',
    colors: ['Black/White', 'Grey/Blue', 'All White'],
  ),
  const Product(
    id: 'pf04',
    name: 'Suede Loafers',
    price: 119.99,
    imageUrl:
        'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
      'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
      'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    ],
    description:
        'Soft suede loafers in charcoal grey. Penny strap detail, leather lining.',
    category: 'Loafers',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['Charcoal', 'Tan', 'Black'],
  ),
  const Product(
    id: 'pf05',
    name: 'Sandals',
    price: 49.99,
    imageUrl:
        'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    ],
    description:
        'Minimalist leather sandals for warm days. Adjustable buckle strap, cushioned footbed.',
    category: 'Sandals',
    brand: 'STRIDE',
    section: 'footwear',
    colors: ['Tan', 'Black', 'White'],
  ),

  // ── ACCESSORIES ───────────────────────────────────────────────────────────
  const Product(
    id: 'pa01',
    name: 'Leather Belt',
    price: 39.99,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    ],
    description:
        'Full-grain leather belt with matte silver buckle. 3.5cm width. Available in multiple sizes.',
    category: 'Belts',
    brand: 'FORM',
    section: 'accessories',
    colors: ['Black', 'Brown', 'Tan'],
  ),
  const Product(
    id: 'pa02',
    name: 'Canvas Tote Bag',
    price: 29.99,
    imageUrl:
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
    ],
    description:
        'Heavyweight canvas tote in natural beige. Interior pocket, reinforced handles. 15L capacity.',
    category: 'Bags',
    brand: 'CARRY',
    section: 'accessories',
    colors: ['Natural', 'Black', 'Navy'],
  ),
  const Product(
    id: 'pa03',
    name: 'Wool Beanie',
    price: 24.99,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
    ],
    description:
        'Ribbed wool beanie in charcoal grey. 100% merino wool. One size fits all.',
    category: 'Hats',
    brand: 'FIBER',
    section: 'accessories',
    colors: ['Charcoal', 'Black', 'Cream'],
  ),
  const Product(
    id: 'pa04',
    name: 'Silver Watch',
    price: 199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
    ],
    description:
        'Minimalist silver watch with mesh strap. 40mm case, sapphire crystal, water resistant 5ATM.',
    category: 'Watches',
    brand: 'TICK',
    section: 'accessories',
    colors: ['Silver', 'Gold', 'Rose Gold'],
  ),
  const Product(
    id: 'pa05',
    name: 'Aviator Sunglasses',
    price: 59.99,
    imageUrl:
        'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    ],
    description:
        'Classic gold-frame aviator sunglasses. UV400 protection, polarised lens. Lightweight titanium frame.',
    category: 'Eyewear',
    brand: 'SHADE',
    section: 'accessories',
    colors: ['Gold/Brown', 'Silver/Grey', 'Black/Black'],
  ),
  const Product(
    id: 'pa06',
    name: 'Leather Wallet',
    price: 44.99,
    imageUrl:
        'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    ],
    description:
        'Slim bifold wallet in full-grain leather. 6 card slots, 2 cash compartments. RFID protected.',
    category: 'Wallets',
    brand: 'FORM',
    section: 'accessories',
    colors: ['Black', 'Brown', 'Tan'],
  ),

  // ── Extra mens for home deck ───────────────────────────────────────────────
  const Product(
    id: 'p008',
    name: 'Black Denim Jacket',
    price: 129.99,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
      'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
    ],
    description:
        'Classic denim jacket in washed black. A layering staple for every season.',
    category: 'Jackets',
    brand: 'RAW',
    section: 'mens',
    colors: ['Black', 'Dark Wash', 'Blue'],
  ),
  const Product(
    id: 'p011',
    name: 'Graphic Print Tee',
    price: 34.99,
    imageUrl:
        'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    ],
    description:
        'Bold monochrome graphic tee. Street art meets minimal fashion.',
    category: 'T-Shirts',
    brand: 'VOID',
    section: 'mens',
    colors: ['White', 'Black', 'Grey'],
  ),
  const Product(
    id: 'p012',
    name: 'Black Parka Coat',
    price: 249.99,
    imageUrl:
        'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
    ],
    description:
        'Heavy-duty parka in matte black. Warmth without compromising on style.',
    category: 'Coats',
    brand: 'SHADE',
    section: 'mens',
    colors: ['Black', 'Olive', 'Navy'],
  ),
  const Product(
    id: 'p013',
    name: 'Cotton Polo Shirt',
    price: 54.99,
    imageUrl:
        'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
    ],
    description:
        'Pique cotton polo in crisp white. Understated elegance for casual occasions.',
    category: 'Polo',
    brand: 'PURITY',
    section: 'mens',
    colors: ['White', 'Navy', 'Black'],
  ),
  const Product(
    id: 'p014',
    name: 'Jogger Sweatpants',
    price: 69.99,
    imageUrl:
        'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    ],
    description:
        'Tapered joggers in heather grey. Comfort meets clean aesthetic.',
    category: 'Pants',
    brand: 'VOID',
    section: 'mens',
    colors: ['Heather Grey', 'Black', 'Navy'],
  ),
];
