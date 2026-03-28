class Product {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String category;
  final double price;
  final List<String> tags;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.price,
    required this.tags,
  });
}

class ProductData {
  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        name: 'Handmade Macrame Wall Hanging',
        description: 'Beautiful boho-style macrame wall decoration perfect for living rooms',
        imageUrl: 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=800',
        category: 'Wall Decor',
        price: 899.00,
        tags: ['macrame', 'wall-art', 'boho'],
      ),
      Product(
        id: '2',
        name: 'Terracotta Planter Set',
        description: 'Set of 3 handcrafted terracotta planters with ethnic designs',
        imageUrl: 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=800',
        category: 'Home Decor',
        price: 649.00,
        tags: ['planters', 'terracotta', 'garden'],
      ),
      Product(
        id: '3',
        name: 'Jute Table Runner',
        description: 'Eco-friendly jute table runner with traditional block print',
        imageUrl: 'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?w=800',
        category: 'Table Decor',
        price: 449.00,
        tags: ['jute', 'table-decor', 'eco-friendly'],
      ),
      Product(
        id: '4',
        name: 'Wooden Key Holder',
        description: 'Handcrafted wooden key holder with intricate carvings',
        imageUrl: 'https://images.unsplash.com/photo-1615529182904-14819c35db37?w=800',
        category: 'Organizers',
        price: 349.00,
        tags: ['wood', 'organizer', 'carved'],
      ),
      Product(
        id: '5',
        name: 'Dreamcatcher - Feather Design',
        description: 'Traditional dreamcatcher with natural feathers and beads',
        imageUrl: 'https://images.unsplash.com/photo-1599839575945-a9e5af0c3fa5?w=800',
        category: 'Wall Decor',
        price: 549.00,
        tags: ['dreamcatcher', 'feathers', 'traditional'],
      ),
      Product(
        id: '6',
        name: 'Handwoven Basket Set',
        description: 'Set of 3 handwoven baskets in different sizes',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
        category: 'Storage',
        price: 799.00,
        tags: ['baskets', 'woven', 'storage'],
      ),
      Product(
        id: '7',
        name: 'Clay Diya Set',
        description: 'Traditional handmade clay diyas, set of 12',
        imageUrl: 'https://images.unsplash.com/photo-1605811345773-de8e0d1c2e4c?w=800',
        category: 'Festive',
        price: 199.00,
        tags: ['diya', 'clay', 'festive'],
      ),
      Product(
        id: '8',
        name: 'Bamboo Wind Chimes',
        description: 'Eco-friendly bamboo wind chimes with soothing sounds',
        imageUrl: 'https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?w=800',
        category: 'Garden Decor',
        price: 399.00,
        tags: ['bamboo', 'wind-chimes', 'garden'],
      ),
      Product(
        id: '9',
        name: 'Handpainted Coasters',
        description: 'Set of 6 wooden coasters with mandala designs',
        imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800',
        category: 'Table Decor',
        price: 299.00,
        tags: ['coasters', 'painted', 'mandala'],
      ),
      Product(
        id: '10',
        name: 'Crochet Cushion Covers',
        description: 'Handmade crochet cushion covers, set of 2',
        imageUrl: 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800',
        category: 'Home Textiles',
        price: 699.00,
        tags: ['crochet', 'cushions', 'handmade'],
      ),
      Product(
        id: '11',
        name: 'Paper Mache Jewelry Box',
        description: 'Colorful paper mache jewelry box with traditional motifs',
        imageUrl: 'https://images.unsplash.com/photo-1611652022419-a9419f74343d?w=800',
        category: 'Storage',
        price: 449.00,
        tags: ['paper-mache', 'jewelry-box', 'colorful'],
      ),
      Product(
        id: '12',
        name: 'Fabric Wall Tapestry',
        description: 'Large handwoven fabric tapestry with geometric patterns',
        imageUrl: 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca?w=800',
        category: 'Wall Decor',
        price: 1299.00,
        tags: ['tapestry', 'fabric', 'geometric'],
      ),
    ];
  }
}
