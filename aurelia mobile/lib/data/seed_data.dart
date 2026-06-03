import '../models/models.dart';

// ─── 6 Categories ─────────────────────────────────────────────────────────────
final List<Category> seedCategories = [
  Category(
    id: 'cat_new',
    name: 'New Arrivals',
    imageUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&q=80&w=800',
    order: 0,
  ),
  Category(
    id: 'cat_women',
    name: 'Womenswear',
    imageUrl:
        'https://images.unsplash.com/photo-1515377905703-c4788e51af15?auto=format&fit=crop&q=80&w=800',
    order: 1,
  ),
  Category(
    id: 'cat_men',
    name: 'Menswear',
    imageUrl:
        'https://images.unsplash.com/photo-1488161628813-244a2ceba245?auto=format&fit=crop&q=80&w=800',
    order: 2,
  ),
  Category(
    id: 'cat_access',
    name: 'Accessories',
    imageUrl:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&q=80&w=800',
    order: 3,
  ),
  Category(
    id: 'cat_limited',
    name: 'Limited Edition',
    imageUrl:
        'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&q=80&w=800',
    order: 4,
  ),
  Category(
    id: 'cat_footwear',
    name: 'Footwear',
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=800',
    order: 5,
  ),
];

// ─── 22 Products ──────────────────────────────────────────────────────────────
final List<Product> seedProducts = [
  // ── New Arrivals ──────────────────────────────────────────────────────────
  Product(
    id: 'prod_001',
    name: 'Architectural Blazer',
    description:
        'A premium linen-blend blazer with a structured silhouette and refined lapels. Crafted for the discerning modern wardrobe.',
    price: 45000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#F5F0EB', '#6D5151'],
    rating: 4.8,
    stockCount: 30,
  ),
  Product(
    id: 'prod_002',
    name: 'Petal Pleat Dress',
    description:
        'Recycled chiffon dress with intricate pleating and a soft flowing silhouette. A statement piece for any occasion.',
    price: 38000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1515377905703-c4788e51af15?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#FFE8EA', '#F5F0EB', '#C8A882'],
    rating: 4.7,
    stockCount: 25,
  ),
  Product(
    id: 'prod_003',
    name: 'Cashmere Turtleneck',
    description:
        'Pure Grade-A cashmere turtleneck with a relaxed yet refined fit. The ultimate in understated luxury.',
    price: 52000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#C8A882', '#1A1C1C', '#6D5151'],
    rating: 4.9,
    stockCount: 20,
  ),

  // ── Womenswear ─────────────────────────────────────────────────────────────
  Product(
    id: 'prod_004',
    name: 'Silk Slip Dress',
    description:
        '100% mulberry silk slip dress with a bias cut and adjustable straps. Effortlessly elegant for day-to-night.',
    price: 58000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#C8A882', '#F5F0EB', '#1A1C1C'],
    rating: 4.8,
    stockCount: 18,
  ),
  Product(
    id: 'prod_005',
    name: 'Tailored Wide-Leg Trousers',
    description:
        'High-waisted wide-leg trousers in a premium wool-blend. Impeccably tailored for a polished silhouette.',
    price: 34000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#6D5151', '#C8A882'],
    rating: 4.6,
    stockCount: 40,
  ),
  Product(
    id: 'prod_006',
    name: 'Linen Wrap Blouse',
    description:
        'Effortlessly chic wrap blouse in 100% linen. Features a relaxed silhouette with self-tie waist detail.',
    price: 22000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1564257577826-fc53e68abb01?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#FFE8EA', '#F5F0EB', '#C8A882'],
    rating: 4.5,
    stockCount: 35,
  ),
  Product(
    id: 'prod_007',
    name: 'Organza Maxi Skirt',
    description:
        'Floor-length organza skirt with a floaty, voluminous silhouette. A modern take on evening elegance.',
    price: 41000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#F5F0EB', '#C8A882', '#FFE8EA'],
    rating: 4.7,
    stockCount: 15,
  ),

  // ── Menswear ───────────────────────────────────────────────────────────────
  Product(
    id: 'prod_008',
    name: 'Slim Oxford Shirt',
    description:
        'Classic Oxford weave shirt in a slim-fit silhouette. Crafted from premium Supima cotton for exceptional softness.',
    price: 18000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL', 'XXL'],
    colors: ['#F5F0EB', '#1A1C1C', '#6D5151'],
    rating: 4.6,
    stockCount: 50,
  ),
  Product(
    id: 'prod_009',
    name: 'Wool Overcoat',
    description:
        'Double-breasted wool overcoat with a structured shoulder and clean lines. A timeless investment piece.',
    price: 78000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1544022613-e87ca75a784a?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#6D5151'],
    rating: 4.9,
    stockCount: 12,
  ),
  Product(
    id: 'prod_010',
    name: 'Slim Tailored Trousers',
    description:
        'Italian wool-blend tailored trousers with a slim silhouette. Features a flat front and subtle taper.',
    price: 28000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1593030103268-1e1e38c81cf0?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['28', '30', '32', '34', '36'],
    colors: ['#1A1C1C', '#6D5151', '#C8A882'],
    rating: 4.5,
    stockCount: 45,
  ),
  Product(
    id: 'prod_011',
    name: 'Merino Crew Sweater',
    description:
        'Extra-fine merino wool crew-neck sweater with a relaxed-fit silhouette. Supremely soft with excellent temperature regulation.',
    price: 32000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1576566588028-4147f3842f27?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL', 'XXL'],
    colors: ['#C8A882', '#1A1C1C', '#6D5151'],
    rating: 4.7,
    stockCount: 38,
  ),

  // ── Accessories ────────────────────────────────────────────────────────────
  Product(
    id: 'prod_012',
    name: 'Equestrian Leather Pouch',
    description:
        'Hand-stitched calfskin leather pouch designed for elegance and functionality. Features a signature gold clasp.',
    price: 32000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#6D5151', '#1A1C1C', '#C8A882'],
    rating: 4.8,
    stockCount: 20,
  ),
  Product(
    id: 'prod_013',
    name: 'Orbit Sterling Hoops',
    description:
        '925 Sterling Silver hoops with a unique sculptural circular design. Lightweight with a polished finish.',
    price: 12500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#C8A882', '#F5F0EB'],
    rating: 4.6,
    stockCount: 60,
  ),
  Product(
    id: 'prod_014',
    name: 'Minimalist Structured Tote',
    description:
        'A clean, functional tote bag made from sustainable vegan leather. Features interior organisation pockets.',
    price: 28000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#1A1C1C', '#C8A882', '#F5F0EB'],
    rating: 4.7,
    stockCount: 25,
  ),
  Product(
    id: 'prod_015',
    name: 'Silk Square Scarf',
    description:
        'Hand-rolled 100% silk twill scarf with an exclusive Aurelia print. A versatile wardrobe essential.',
    price: 14500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1601924638867-3a6de6b7a500?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['90x90cm'],
    colors: ['#FFE8EA', '#C8A882', '#1A1C1C'],
    rating: 4.5,
    stockCount: 40,
  ),
  Product(
    id: 'prod_016',
    name: 'Leather Belt',
    description:
        'Full-grain leather belt with brushed gold buckle. Crafted in Italy with hand-finished edges.',
    price: 9800.00,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['70cm', '80cm', '90cm', '100cm'],
    colors: ['#6D5151', '#1A1C1C'],
    rating: 4.6,
    stockCount: 55,
  ),

  // ── Limited Edition ────────────────────────────────────────────────────────
  Product(
    id: 'prod_017',
    name: 'Atelier Embroidered Jacket',
    description:
        'Limited-run hand-embroidered silk-blend jacket. Each piece is individually numbered and comes with a certificate of authenticity.',
    price: 125000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_limited',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#1A1C1C', '#C8A882'],
    rating: 5.0,
    stockCount: 5,
  ),
  Product(
    id: 'prod_018',
    name: 'Collector Leather Bag',
    description:
        'A collector-edition structured bag in hand-dyed calfskin. Produced in a run of 50 pieces worldwide.',
    price: 98000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_limited',
    sizes: ['One Size'],
    colors: ['#6D5151'],
    rating: 4.9,
    stockCount: 8,
  ),
  Product(
    id: 'prod_019',
    name: 'Heritage Knitwear Set',
    description:
        'A coordinated knitwear set in heritage-pattern cashmere, inspired by Aurelia\'s archival collections.',
    price: 72000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_limited',
    sizes: ['S', 'M', 'L'],
    colors: ['#C8A882', '#6D5151'],
    rating: 4.8,
    stockCount: 10,
  ),

  // ── Footwear ───────────────────────────────────────────────────────────────
  Product(
    id: 'prod_020',
    name: 'Sculptural Heel Mule',
    description:
        'Architectural leather mule with a sculptural stacked heel. Hand-finished in our Italian atelier.',
    price: 48000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_footwear',
    sizes: ['35', '36', '37', '38', '39', '40'],
    colors: ['#C8A882', '#1A1C1C', '#6D5151'],
    rating: 4.7,
    stockCount: 22,
  ),
  Product(
    id: 'prod_021',
    name: 'Clean Leather Sneaker',
    description:
        'Premium leather sneaker with a minimalist design and cloud-foam sole. The intersection of luxury and comfort.',
    price: 36000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_footwear',
    sizes: ['38', '39', '40', '41', '42', '43', '44'],
    colors: ['#F5F0EB', '#1A1C1C'],
    rating: 4.6,
    stockCount: 30,
  ),
  Product(
    id: 'prod_022',
    name: 'Suede Chelsea Boot',
    description:
        'Italian suede Chelsea boot with an elastic gore panel and pull-tab. Resoleable for lasting wear.',
    price: 62000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1608256246200-53e635b5b65f?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_footwear',
    sizes: ['36', '37', '38', '39', '40', '41', '42'],
    colors: ['#6D5151', '#1A1C1C', '#C8A882'],
    rating: 4.8,
    stockCount: 18,
  ),

  // ── New Arrivals — 5 new ──────────────────────────────────────────────────
  Product(
    id: 'prod_023',
    name: 'Draped Satin Blouse',
    description:
        'Fluid satin blouse with a front drape detail and relaxed cuffs. A versatile piece for day or evening dressing.',
    price: 27500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1614251056216-f748f76cd228?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#C8A882', '#F5F0EB', '#1A1C1C'],
    rating: 4.7,
    stockCount: 28,
  ),
  Product(
    id: 'prod_024',
    name: 'Structured Bomber Jacket',
    description:
        'Premium wool-blend bomber with a ribbed collar, cuffs, and hem. A contemporary take on a wardrobe classic.',
    price: 56000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#6D5151'],
    rating: 4.8,
    stockCount: 15,
  ),
  Product(
    id: 'prod_025',
    name: 'Pleated Midi Skirt',
    description:
        'Knife-pleated midi skirt in a lightweight crepe fabric. Pairs effortlessly with knitwear or tailored tops.',
    price: 31000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#F5F0EB', '#C8A882', '#1A1C1C'],
    rating: 4.6,
    stockCount: 22,
  ),
  Product(
    id: 'prod_026',
    name: 'Collarless Wool Coat',
    description:
        'Minimalist collarless coat in a double-faced wool blend. Clean lines and a relaxed silhouette define this season-defining piece.',
    price: 88000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1544022613-e87ca75a784a?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#C8A882', '#1A1C1C', '#F5F0EB'],
    rating: 4.9,
    stockCount: 10,
  ),
  Product(
    id: 'prod_027',
    name: 'High-Neck Rib Knit',
    description:
        'Ribbed-knit high-neck top in a stretch-cotton blend. A foundational layering piece with a sleek, fitted silhouette.',
    price: 16500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1576566588028-4147f3842f27?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_new',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#F5F0EB', '#6D5151'],
    rating: 4.5,
    stockCount: 45,
  ),

  // ── Womenswear — 5 new ────────────────────────────────────────────────────
  Product(
    id: 'prod_028',
    name: 'Asymmetric Linen Dress',
    description:
        'Washed linen dress with an asymmetric hem and open-back detail. Effortlessly chic for warm-season dressing.',
    price: 42000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#F5F0EB', '#C8A882', '#FFE8EA'],
    rating: 4.7,
    stockCount: 20,
  ),
  Product(
    id: 'prod_029',
    name: 'Knitted Cardigan Set',
    description:
        'Matching cardigan and shorts set in a fine-knit cotton blend. A co-ordinated look that transitions from day to evening.',
    price: 48000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#C8A882', '#F5F0EB', '#6D5151'],
    rating: 4.8,
    stockCount: 14,
  ),
  Product(
    id: 'prod_030',
    name: 'Ruched Velvet Top',
    description:
        'Fitted velvet top with ruched side detail and adjustable spaghetti straps. Statement piece for elevated evenings.',
    price: 24000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M'],
    colors: ['#6D5151', '#1A1C1C', '#FFE8EA'],
    rating: 4.6,
    stockCount: 18,
  ),
  Product(
    id: 'prod_031',
    name: 'Belted Trench Coat',
    description:
        'Classic double-breasted trench in a water-resistant cotton gabardine. Timeless outerwear with a modern fit.',
    price: 76000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#C8A882', '#1A1C1C'],
    rating: 4.9,
    stockCount: 9,
  ),
  Product(
    id: 'prod_032',
    name: 'Tailored Shorts',
    description:
        'High-waisted tailored shorts in a premium ponte fabric. Smart enough for the office, cool enough for weekends.',
    price: 22000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_women',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#1A1C1C', '#6D5151', '#F5F0EB'],
    rating: 4.5,
    stockCount: 32,
  ),

  // ── Menswear — 5 new ──────────────────────────────────────────────────────
  Product(
    id: 'prod_033',
    name: 'Linen Overshirt',
    description:
        'Relaxed-fit linen overshirt with a chest patch pocket and button-through front. Perfect for layering in warmer months.',
    price: 21000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL', 'XXL'],
    colors: ['#F5F0EB', '#C8A882', '#6D5151'],
    rating: 4.6,
    stockCount: 40,
  ),
  Product(
    id: 'prod_034',
    name: 'Structured Chinos',
    description:
        'Slim-fit chino trousers in a stretch-cotton twill. Refined and polished — works as well in the office as it does at the weekend.',
    price: 26000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1593030103268-1e1e38c81cf0?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['28', '30', '32', '34', '36', '38'],
    colors: ['#C8A882', '#1A1C1C', '#F5F0EB'],
    rating: 4.5,
    stockCount: 50,
  ),
  Product(
    id: 'prod_035',
    name: 'Polo Collar Tee',
    description:
        'Premium Pima-cotton polo with a ribbed collar and two-button placket. An essential that elevates any casual look.',
    price: 14500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1488161628813-244a2ceba245?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL', 'XXL'],
    colors: ['#F5F0EB', '#1A1C1C', '#C8A882'],
    rating: 4.4,
    stockCount: 60,
  ),
  Product(
    id: 'prod_036',
    name: 'Quilted Vest',
    description:
        'Lightweight quilted vest in a matte nylon shell with a concealed zip and side pockets. The perfect mid-layer for transitional weather.',
    price: 34000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1544022613-e87ca75a784a?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#6D5151'],
    rating: 4.7,
    stockCount: 25,
  ),
  Product(
    id: 'prod_037',
    name: 'Double-Breasted Suit Jacket',
    description:
        'Peak-lapel double-breasted jacket in an Italian wool blend. Sharp, confident, and unmistakably Aurelia.',
    price: 92000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_men',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['#1A1C1C', '#6D5151'],
    rating: 4.9,
    stockCount: 8,
  ),

  // ── Accessories — 5 new ───────────────────────────────────────────────────
  Product(
    id: 'prod_038',
    name: 'Chain Link Bracelet',
    description:
        'Chunky gold-plated brass chain link bracelet. A bold statement accessory that pairs with any look.',
    price: 8500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#C8A882', '#F5F0EB'],
    rating: 4.6,
    stockCount: 55,
  ),
  Product(
    id: 'prod_039',
    name: 'Crossbody Leather Bag',
    description:
        'Compact pebbled-leather crossbody with an adjustable strap and three interior compartments. Style meets function.',
    price: 38000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#1A1C1C', '#6D5151', '#C8A882'],
    rating: 4.7,
    stockCount: 22,
  ),
  Product(
    id: 'prod_040',
    name: 'Wool Felt Hat',
    description:
        'Wide-brim wool felt hat with a grosgrain band. A seasonal essential with a timeless silhouette.',
    price: 11500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1520006403909-838d6b92c22e?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['S/M', 'L/XL'],
    colors: ['#1A1C1C', '#C8A882', '#6D5151'],
    rating: 4.5,
    stockCount: 35,
  ),
  Product(
    id: 'prod_041',
    name: 'Sunglasses Oversized',
    description:
        'Oversized acetate sunglasses with UV400 lenses. A statement frame that oozes effortless cool.',
    price: 17500.00,
    imageUrl:
        'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['One Size'],
    colors: ['#1A1C1C', '#6D5151', '#C8A882'],
    rating: 4.6,
    stockCount: 30,
  ),
  Product(
    id: 'prod_042',
    name: 'Cashmere Blend Gloves',
    description:
        'Touch-screen compatible cashmere-blend gloves with a leather palm panel. Warmth and luxury for colder months.',
    price: 13000.00,
    imageUrl:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&q=80&w=800',
    categoryId: 'cat_access',
    sizes: ['S/M', 'L/XL'],
    colors: ['#1A1C1C', '#6D5151', '#C8A882'],
    rating: 4.7,
    stockCount: 40,
  ),
];
