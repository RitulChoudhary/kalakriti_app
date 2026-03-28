class Product {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<String> imageUrls360;
  final String category;
  final double price;
  final double? originalPrice;
  final List<String> tags;
  final String material;
  final bool isFeatured;
  final int stockCount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    this.imageUrls360 = const [],
    required this.category,
    required this.price,
    this.originalPrice,
    required this.tags,
    this.material = '',
    this.isFeatured = false,
    this.stockCount = 10,
  });

  bool get hasDiscount => originalPrice != null && originalPrice! > price;
  int get discountPercentage => hasDiscount 
      ? (((originalPrice! - price) / originalPrice!) * 100).round() 
      : 0;
}

class ProductData {
  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        name: 'Ocean Wave Resin Coaster Set',
        description: 'Stunning handcrafted resin coasters with ocean wave design, gold leaf accents, and glossy finish. Each piece is unique.',
        imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800',
          'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800',
          'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800&sat=-100',
          'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800&sat=-100',
        ],
        category: 'Resin Art',
        price: 1299.00,
        originalPrice: 1799.00,
        material: 'Epoxy Resin, Gold Leaf',
        isFeatured: true,
        stockCount: 5,
        tags: ['resin', 'coasters', 'ocean', 'gold-leaf'],
      ),
      Product(
        id: '2',
        name: 'Galaxy Resin Tray',
        description: 'Mesmerizing galaxy-themed resin serving tray with metallic pigments and star glitter. Perfect for home decor.',
        imageUrl: 'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800',
          'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800&hue=30',
          'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800&hue=60',
          'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800&hue=90',
        ],
        category: 'Resin Art',
        price: 2499.00,
        originalPrice: 3299.00,
        material: 'Epoxy Resin, Metallic Pigments',
        isFeatured: true,
        stockCount: 3,
        tags: ['resin', 'tray', 'galaxy', 'serving'],
      ),
      Product(
        id: '3',
        name: 'Floral Resin Jewelry Box',
        description: 'Elegant jewelry box with preserved flowers encased in crystal-clear resin. A timeless keepsake.',
        imageUrl: 'https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=800',
          'https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=800&brightness=10',
          'https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=800&brightness=20',
        ],
        category: 'Resin Art',
        price: 1899.00,
        material: 'Epoxy Resin, Dried Flowers',
        isFeatured: false,
        stockCount: 8,
        tags: ['resin', 'jewelry-box', 'floral', 'preserved'],
      ),
      Product(
        id: '4',
        name: 'Embroidered Silk Kurti',
        description: 'Handcrafted silk kurti with intricate thread embroidery and mirror work. Traditional craftsmanship meets modern design.',
        imageUrl: 'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=800',
          'https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=800',
          'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=800&sat=-50',
        ],
        category: 'Handcrafted Attire',
        price: 3499.00,
        originalPrice: 4999.00,
        material: 'Pure Silk, Cotton Thread',
        isFeatured: true,
        stockCount: 6,
        tags: ['kurti', 'silk', 'embroidery', 'ethnic'],
      ),
      Product(
        id: '5',
        name: 'Block Print Cotton Dress',
        description: 'Beautiful hand block printed cotton dress with natural dyes. Comfortable and eco-friendly.',
        imageUrl: 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800',
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800&hue=20',
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800&hue=40',
        ],
        category: 'Handcrafted Attire',
        price: 2299.00,
        material: 'Cotton, Natural Dyes',
        isFeatured: false,
        stockCount: 12,
        tags: ['dress', 'block-print', 'cotton', 'natural'],
      ),
      Product(
        id: '6',
        name: 'Tie-Dye Palazzo Set',
        description: 'Vibrant hand tie-dyed palazzo with matching top. Each piece has unique patterns.',
        imageUrl: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?w=800',
        category: 'Handcrafted Attire',
        price: 1899.00,
        originalPrice: 2499.00,
        material: 'Rayon, Fabric Dyes',
        isFeatured: false,
        stockCount: 10,
        tags: ['palazzo', 'tie-dye', 'set', 'colorful'],
      ),
      Product(
        id: '7',
        name: 'Marble Resin Clock',
        description: 'Sophisticated wall clock with marble effect resin and gold accents. Functional art piece.',
        imageUrl: 'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?w=800',
          'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?w=800&brightness=10',
        ],
        category: 'Resin Art',
        price: 2199.00,
        material: 'Epoxy Resin, Gold Leaf',
        isFeatured: true,
        stockCount: 4,
        tags: ['clock', 'resin', 'marble', 'wall-decor'],
      ),
      Product(
        id: '8',
        name: 'Geode Resin Coaster Set',
        description: 'Luxurious geode-inspired resin coasters with metallic edges. Set of 4 unique pieces.',
        imageUrl: 'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800',
          'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800&hue=30',
          'https://images.unsplash.com/photo-1618220179428-22790b461013?w=800&hue=60',
        ],
        category: 'Resin Art',
        price: 1599.00,
        originalPrice: 2199.00,
        material: 'Epoxy Resin, Metallic Powder',
        isFeatured: false,
        stockCount: 7,
        tags: ['coasters', 'geode', 'resin', 'metallic'],
      ),
      Product(
        id: '9',
        name: 'Bandhani Silk Dupatta',
        description: 'Traditional bandhani (tie-dye) silk dupatta with intricate patterns. Heritage craft at its finest.',
        imageUrl: 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=800',
        category: 'Handcrafted Attire',
        price: 2799.00,
        material: 'Pure Silk',
        isFeatured: false,
        stockCount: 5,
        tags: ['dupatta', 'bandhani', 'silk', 'traditional'],
      ),
      Product(
        id: '10',
        name: 'Chikankari Kurta Set',
        description: 'Exquisite chikankari embroidery on premium cotton. Includes kurta and palazzo.',
        imageUrl: 'https://images.unsplash.com/photo-1583391733956-6c78276477e2?w=800',
        category: 'Handcrafted Attire',
        price: 3999.00,
        originalPrice: 5499.00,
        material: 'Cotton, Thread Embroidery',
        isFeatured: true,
        stockCount: 4,
        tags: ['chikankari', 'kurta', 'embroidery', 'set'],
      ),
      Product(
        id: '11',
        name: 'Abstract Resin Wall Art',
        description: 'Large abstract resin wall art with fluid patterns and metallic accents. Statement piece for any room.',
        imageUrl: 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800',
        imageUrls360: [
          'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800',
          'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800&hue=45',
          'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800&hue=90',
        ],
        category: 'Resin Art',
        price: 4999.00,
        originalPrice: 6999.00,
        material: 'Epoxy Resin, Canvas',
        isFeatured: true,
        stockCount: 2,
        tags: ['wall-art', 'resin', 'abstract', 'large'],
      ),
      Product(
        id: '12',
        name: 'Hand-Painted Kaftan',
        description: 'Flowing kaftan with hand-painted floral motifs. Perfect for summer evenings.',
        imageUrl: 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800',
        category: 'Handcrafted Attire',
        price: 2599.00,
        material: 'Cotton Silk, Fabric Paint',
        isFeatured: false,
        stockCount: 8,
        tags: ['kaftan', 'painted', 'floral', 'summer'],
      ),
    ];
  }
}
