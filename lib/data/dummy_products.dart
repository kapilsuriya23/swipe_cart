import '../models/product_model.dart';

/// Complete product catalogue — 6 sections × ~8 products each = 48 products.
/// Every product has:
///   • id, name, price (INR), imageUrl, images (3 angles), description
///   • category, brand, section, colors
///
/// Sections: mens | womens | boys | girls | footwear | accessories

final List<Product> dummyProducts = [
  // ═══════════════════════════════════════════════════════════════════════════
  // MEN'S
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'm001',
    name: 'Oversized Black Tee',
    price: 2499,
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
      'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=600&q=80',
    ],
    description:
        'Premium 100% cotton oversized tee in jet black. Relaxed drop-shoulder fit, ribbed crew neck. A versatile wardrobe staple that works with everything.',
    category: 'T-Shirts',
    brand: 'VOID',
    section: 'mens',
    colors: ['Black', 'White', 'Ash Grey'],
  ),
  const Product(
    id: 'm002',
    name: 'Slim White Dress Shirt',
    price: 4999,
    imageUrl:
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    ],
    description:
        'Crisp poplin dress shirt with a modern slim cut. Spread collar, single-button cuffs, and a clean placket. Versatile from boardroom to evening.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'mens',
    colors: ['White', 'Light Blue', 'Black'],
  ),
  const Product(
    id: 'm003',
    name: 'Charcoal Hoodie',
    price: 6499,
    imageUrl:
        'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1509942774463-acf339cf87d5?w=600&q=80',
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    ],
    description:
        'Ultra-soft 320gsm fleece hoodie in deep charcoal. Kangaroo pocket, adjustable drawstring hood. Heavyweight warmth without the bulk.',
    category: 'Hoodies',
    brand: 'VOID',
    section: 'mens',
    colors: ['Charcoal', 'Black', 'Navy'],
  ),
  const Product(
    id: 'm004',
    name: 'Black Slim Chinos',
    price: 7499,
    imageUrl:
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=600&q=80',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    ],
    description:
        'Tailored slim-fit chinos in matte black stretch cotton. Mid-rise waist, tapered leg. Office to streetwear effortlessly.',
    category: 'Pants',
    brand: 'FORM',
    section: 'mens',
    colors: ['Black', 'Navy', 'Khaki'],
  ),
  const Product(
    id: 'm005',
    name: 'Monochrome Bomber',
    price: 12499,
    imageUrl:
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
      'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    ],
    description:
        'Sleek satin bomber jacket in all black. Ribbed collar, cuffs and hem. Understated luxury for the modern wardrobe.',
    category: 'Jackets',
    brand: 'SHADE',
    section: 'mens',
    colors: ['Black', 'Olive', 'Navy'],
  ),
  const Product(
    id: 'm006',
    name: 'Structured Blazer',
    price: 16999,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=600&q=80',
      'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    ],
    description:
        'Single-button structured blazer in midnight black. Notch lapels, two-button sleeve vents. Power dressing, simplified.',
    category: 'Blazers',
    brand: 'FORM',
    section: 'mens',
    colors: ['Black', 'Charcoal', 'Navy'],
  ),
  const Product(
    id: 'm007',
    name: 'Raw Hem Jeans',
    price: 9999,
    imageUrl:
        'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
      'https://images.unsplash.com/photo-1475178626620-a4d074967452?w=600&q=80',
      'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=600&q=80',
    ],
    description:
        'Slim-fit black denim with raw hem detail. 12oz stretch denim, five-pocket styling. Edgy yet refined.',
    category: 'Jeans',
    brand: 'RAW',
    section: 'mens',
    colors: ['Black', 'Dark Blue', 'Grey'],
  ),
  const Product(
    id: 'm008',
    name: 'Black Parka Coat',
    price: 20999,
    imageUrl:
        'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
      'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=600&q=80',
    ],
    description:
        'Heavy-duty parka in matte black with detachable fur-trim hood. Water-resistant shell, quilted lining. Warmth without compromising on style.',
    category: 'Coats',
    brand: 'SHADE',
    section: 'mens',
    colors: ['Black', 'Olive', 'Khaki'],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // WOMEN'S
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'w001',
    name: 'White Linen Shirt',
    price: 5799,
    imageUrl:
        'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
      'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    ],
    description:
        'Breathable Belgian linen shirt in pure white. Oversized relaxed fit, drop shoulders. The ultimate summer essential with timeless appeal.',
    category: 'Shirts',
    brand: 'PURITY',
    section: 'womens',
    colors: ['White', 'Ecru', 'Sky Blue'],
  ),
  const Product(
    id: 'w002',
    name: 'Grey Knit Sweater',
    price: 8299,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
      'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    ],
    description:
        'Fine-knit merino wool sweater in medium grey. Ribbed cuffs and hem, relaxed crew neck. Sophisticated and incredibly soft against skin.',
    category: 'Knitwear',
    brand: 'FIBER',
    section: 'womens',
    colors: ['Grey', 'Cream', 'Black', 'Dusty Pink'],
  ),
  const Product(
    id: 'w003',
    name: 'Minimal Turtleneck',
    price: 6499,
    imageUrl:
        'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
      'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    ],
    description:
        'Ribbed stretch-cotton turtleneck in off-white. Slim fit, mid-length body. Clean lines and maximum impact for minimal effort.',
    category: 'Tops',
    brand: 'FIBER',
    section: 'womens',
    colors: ['Off-White', 'Black', 'Camel', 'Sage'],
  ),
  const Product(
    id: 'w004',
    name: 'Wide-Leg Trousers',
    price: 9199,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=600&q=80',
    ],
    description:
        'Flowy wide-leg trousers in charcoal grey crepe. High-rise waist, full-length leg. Effortlessly elegant and supremely comfortable.',
    category: 'Pants',
    brand: 'FORM',
    section: 'womens',
    colors: ['Charcoal', 'Black', 'Camel', 'White'],
  ),
  const Product(
    id: 'w005',
    name: 'Floral Wrap Dress',
    price: 7499,
    imageUrl:
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    ],
    description:
        'Elegant wrap dress in flowing chiffon with a delicate floral print. V-neckline, tie waist, midi length. Perfect for any occasion.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'womens',
    colors: ['Floral Blue', 'Floral Pink', 'Floral Black'],
  ),
  const Product(
    id: 'w006',
    name: 'Oversized Trench Coat',
    price: 24999,
    imageUrl:
        'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=600&q=80',
      'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    ],
    description:
        'Oversized double-breasted trench in ivory cotton gabardine. Storm flap, belted waist, epaulettes. A statement outer layer for all seasons.',
    category: 'Coats',
    brand: 'SHADE',
    section: 'womens',
    colors: ['Ivory', 'Camel', 'Black'],
  ),
  const Product(
    id: 'w007',
    name: 'Zip-Up Cardigan',
    price: 6999,
    imageUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
      'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600&q=80',
      'https://images.unsplash.com/photo-1608063615781-e2ef8c73d114?w=600&q=80',
    ],
    description:
        'Merino wool zip-up cardigan in pale grey. Fine-gauge knit, ribbed trims, slim fit. Layering perfection for the modern minimalist.',
    category: 'Knitwear',
    brand: 'FIBER',
    section: 'womens',
    colors: ['Pale Grey', 'Cream', 'Black', 'Blush'],
  ),
  const Product(
    id: 'w008',
    name: 'High-Waist Leggings',
    price: 4199,
    imageUrl:
        'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
      'https://images.unsplash.com/photo-1609709295948-17d77cb2a69b?w=600&q=80',
    ],
    description:
        'Sculpting high-waist leggings in matte compression fabric. 4-way stretch, hidden waistband pocket. Studio to street in one piece.',
    category: 'Activewear',
    brand: 'FLEX',
    section: 'womens',
    colors: ['Black', 'Charcoal', 'Navy', 'Burgundy'],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // BOYS
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'b001',
    name: 'Boys Graphic Tee',
    price: 1699,
    imageUrl:
        'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
    ],
    description:
        'Fun bold graphic tee in soft jersey cotton. Crew neck, regular fit. Perfect for active boys who love to stand out.',
    category: 'T-Shirts',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['White', 'Black', 'Blue', 'Red'],
  ),
  const Product(
    id: 'b002',
    name: 'Boys Cargo Shorts',
    price: 2499,
    imageUrl:
        'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1591195853828-11db59a44f43?w=600&q=80',
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600&q=80',
      'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=600&q=80',
    ],
    description:
        'Durable ripstop cargo shorts with six pockets. Adjustable waistband, knee-length. Built for adventure.',
    category: 'Shorts',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['Khaki', 'Navy', 'Black', 'Olive'],
  ),
  const Product(
    id: 'b003',
    name: 'Boys Denim Jacket',
    price: 3799,
    imageUrl:
        'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&q=80',
      'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=600&q=80',
    ],
    description:
        'Classic washed denim jacket sized for boys. Button front, chest pockets, ribbed cuffs. A timeless layering piece.',
    category: 'Jackets',
    brand: 'MINI',
    section: 'boys',
    colors: ['Light Blue', 'Dark Blue', 'Black'],
  ),
  const Product(
    id: 'b004',
    name: 'Boys Jogger Set',
    price: 3299,
    imageUrl:
        'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&q=80',
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1509942774463-acf339cf87d5?w=600&q=80',
    ],
    description:
        'Matching fleece hoodie and jogger set. Soft brushed interior, elasticated waist. Comfort all day, every day.',
    category: 'Sets',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['Grey', 'Navy', 'Black', 'Red'],
  ),
  const Product(
    id: 'b005',
    name: 'Boys Polo Shirt',
    price: 2099,
    imageUrl:
        'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=600&q=80',
      'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=600&q=80',
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&q=80',
    ],
    description:
        'Smart pique cotton polo with three-button placket. Regular fit, ribbed collar. Neat enough for school, cool enough for weekends.',
    category: 'Polo',
    brand: 'MINI',
    section: 'boys',
    colors: ['White', 'Navy', 'Red', 'Green'],
  ),
  const Product(
    id: 'b006',
    name: 'Boys Hooded Sweatshirt',
    price: 2899,
    imageUrl:
        'https://images.unsplash.com/photo-1509942774463-acf339cf87d5?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1509942774463-acf339cf87d5?w=600&q=80',
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
      'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
    ],
    description:
        'Cosy pullover hoodie in soft French terry. Kangaroo pocket, printed chest graphic. Weekend ready.',
    category: 'Hoodies',
    brand: 'KIDZ',
    section: 'boys',
    colors: ['Blue', 'Grey', 'Black', 'Orange'],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // GIRLS
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'g001',
    name: 'Girls Ruffle Dress',
    price: 2899,
    imageUrl:
        'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
      'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    ],
    description:
        'Sweet tiered ruffle dress in soft cotton voile. Round neck, short sleeves, A-line silhouette. Perfect for every occasion.',
    category: 'Dresses',
    brand: 'BLOOM',
    section: 'girls',
    colors: ['Pastel Pink', 'Lilac', 'Yellow', 'Mint'],
  ),
  const Product(
    id: 'g002',
    name: 'Girls Denim Skirt',
    price: 2299,
    imageUrl:
        'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=600&q=80',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    ],
    description:
        'Cute A-line denim skirt with a button-front detail. Elasticated back waist for comfort. A closet classic.',
    category: 'Skirts',
    brand: 'MINI',
    section: 'girls',
    colors: ['Light Blue', 'Dark Blue', 'Pink'],
  ),
  const Product(
    id: 'g003',
    name: 'Girls Floral Blouse',
    price: 1899,
    imageUrl:
        'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?w=600&q=80',
      'https://images.unsplash.com/photo-1604695573706-53170668f6a6?w=600&q=80',
      'https://images.unsplash.com/photo-1476234251651-f353703a034d?w=600&q=80',
    ],
    description:
        'Light floral chiffon blouse with flutter sleeves and a smocked tie waist. Floaty and feminine.',
    category: 'Tops',
    brand: 'BLOOM',
    section: 'girls',
    colors: ['Floral Pink', 'Floral Blue', 'Floral Yellow'],
  ),
  const Product(
    id: 'g004',
    name: 'Girls Legging Set',
    price: 2799,
    imageUrl:
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&q=80',
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
      'https://images.unsplash.com/photo-1609709295948-17d77cb2a69b?w=600&q=80',
    ],
    description:
        'Comfortable stretch legging and coordinating top set. Soft cotton blend, printed waistband. Play all day in style.',
    category: 'Sets',
    brand: 'FLEX',
    section: 'girls',
    colors: ['Pink', 'Purple', 'Teal', 'Black'],
  ),
  const Product(
    id: 'g005',
    name: 'Girls Zip Hoodie',
    price: 3099,
    imageUrl:
        'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
      'https://images.unsplash.com/photo-1509942774463-acf339cf87d5?w=600&q=80',
      'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=600&q=80',
    ],
    description:
        'Cosy zip-up hoodie in brushed fleece. Full zip, two side pockets, embroidered logo detail. Soft enough for bedtime, cool enough for school.',
    category: 'Hoodies',
    brand: 'KIDZ',
    section: 'girls',
    colors: ['Light Pink', 'Lilac', 'Mint', 'White'],
  ),
  const Product(
    id: 'g006',
    name: 'Girls Graphic Tee',
    price: 1699,
    imageUrl:
        'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=600&q=80',
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
    ],
    description:
        'Soft cotton graphic tee with a fun print. Regular fit, round neck. A wardrobe must-have for every girl.',
    category: 'T-Shirts',
    brand: 'KIDZ',
    section: 'girls',
    colors: ['White', 'Pink', 'Yellow', 'Lavender'],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // FOOTWEAR
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'f001',
    name: 'White Leather Sneakers',
    price: 7499,
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=600&q=80',
      'https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=600&q=80',
    ],
    description:
        'Clean minimal leather sneakers with a cushioned insole and rubber cupsole. A true classic that goes with everything.',
    category: 'Sneakers',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['White', 'White/Black', 'All Black'],
  ),
  const Product(
    id: 'f002',
    name: 'Black Chelsea Boots',
    price: 11699,
    imageUrl:
        'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    ],
    description:
        'Sleek pull-on Chelsea boots in genuine full-grain leather. Elastic side panels, stacked heel, leather lining. A wardrobe investment.',
    category: 'Boots',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['Black', 'Tan', 'Dark Brown'],
  ),
  const Product(
    id: 'f003',
    name: 'Running Shoes',
    price: 9199,
    imageUrl:
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=600&q=80',
    ],
    description:
        'Lightweight responsive running shoes with engineered mesh upper and foam midsole. Breathable, supportive, built for speed.',
    category: 'Sports',
    brand: 'STRIDE',
    section: 'footwear',
    colors: ['Black/White', 'All White', 'Grey/Neon', 'Navy'],
  ),
  const Product(
    id: 'f004',
    name: 'Suede Loafers',
    price: 9999,
    imageUrl:
        'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1614252369475-531eba835eb1?w=600&q=80',
      'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    ],
    description:
        'Soft suede penny loafers with a leather lining and rubber sole. Slip-on convenience with a dressed-up finish.',
    category: 'Loafers',
    brand: 'SOLE',
    section: 'footwear',
    colors: ['Charcoal', 'Tan', 'Burgundy', 'Navy'],
  ),
  const Product(
    id: 'f005',
    name: 'Leather Sandals',
    price: 4199,
    imageUrl:
        'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=600&q=80',
    ],
    description:
        'Minimalist two-strap leather sandals with a contoured footbed and lightweight rubber sole. The only summer sandal you need.',
    category: 'Sandals',
    brand: 'STRIDE',
    section: 'footwear',
    colors: ['Tan', 'Black', 'White'],
  ),
  const Product(
    id: 'f006',
    name: 'High-Top Canvas',
    price: 3799,
    imageUrl:
        'https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1600269452121-4f2416e55c28?w=600&q=80',
      'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600&q=80',
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    ],
    description:
        'Classic high-top canvas sneakers with vulcanised rubber sole and metal eyelets. A streetwear icon reborn.',
    category: 'Sneakers',
    brand: 'STRIDE',
    section: 'footwear',
    colors: ['Black', 'White', 'Red', 'Navy'],
  ),

  // ═══════════════════════════════════════════════════════════════════════════
  // ACCESSORIES
  // ═══════════════════════════════════════════════════════════════════════════

  const Product(
    id: 'a001',
    name: 'Leather Belt',
    price: 3299,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    ],
    description:
        'Full-grain leather belt with a matte pin-buckle. 35mm width, edge-stitched. The finishing touch to any outfit.',
    category: 'Belts',
    brand: 'FORM',
    section: 'accessories',
    colors: ['Black', 'Tan', 'Dark Brown'],
  ),
  const Product(
    id: 'a002',
    name: 'Canvas Tote Bag',
    price: 2499,
    imageUrl:
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
    ],
    description:
        '16oz heavyweight canvas tote in natural beige. Reinforced handles, internal zip pocket. Carries everything, looks great doing it.',
    category: 'Bags',
    brand: 'CARRY',
    section: 'accessories',
    colors: ['Natural', 'Black', 'Navy', 'Olive'],
  ),
  const Product(
    id: 'a003',
    name: 'Wool Beanie',
    price: 2099,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    ],
    description:
        'Fine-ribbed merino wool beanie with a fold-up cuff. Warm, itch-free, and supremely packable.',
    category: 'Hats',
    brand: 'FIBER',
    section: 'accessories',
    colors: ['Charcoal', 'Black', 'Cream', 'Navy', 'Red'],
  ),
  const Product(
    id: 'a004',
    name: 'Minimalist Silver Watch',
    price: 16999,
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
    ],
    description:
        'Clean dial minimalist watch with a fine mesh stainless steel strap. 36mm case, sapphire-coated glass, water resistant to 50m.',
    category: 'Watches',
    brand: 'TICK',
    section: 'accessories',
    colors: ['Silver/White', 'Silver/Black', 'Gold/White', 'Rose Gold'],
  ),
  const Product(
    id: 'a005',
    name: 'Aviator Sunglasses',
    price: 4999,
    imageUrl:
        'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1577803645773-f96470509666?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    ],
    description:
        'Classic double-bridge aviator sunglasses with UV400 polarised lenses and a gold-tone metal frame. An icon for a reason.',
    category: 'Eyewear',
    brand: 'SHADE',
    section: 'accessories',
    colors: ['Gold/Green', 'Silver/Blue', 'Black/Smoke'],
  ),
  const Product(
    id: 'a006',
    name: 'Slim Leather Wallet',
    price: 3799,
    imageUrl:
        'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&q=80',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    ],
    description:
        'Ultra-slim bifold wallet in vegetable-tanned full-grain leather. Six card slots, note section, RFID blocking lining.',
    category: 'Wallets',
    brand: 'FORM',
    section: 'accessories',
    colors: ['Black', 'Tan', 'Dark Brown', 'Burgundy'],
  ),
  const Product(
    id: 'a007',
    name: 'Knitted Scarf',
    price: 2799,
    imageUrl:
        'https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?w=600&q=80',
    images: [
      'https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?w=600&q=80',
      'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?w=600&q=80',
      'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    ],
    description:
        'Chunky-knit merino wool scarf in a classic ribbed pattern. Generously wide and long enough to wrap twice. Fringe-trimmed ends.',
    category: 'Scarves',
    brand: 'FIBER',
    section: 'accessories',
    colors: ['Camel', 'Charcoal', 'Cream', 'Burgundy'],
  ),
];
