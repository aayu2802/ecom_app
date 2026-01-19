class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  // Optional fields for UI
  final double rating;
  final int reviewCount;
  final String seller;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    this.rating = 4.5, // default rating
    this.reviewCount = 10, // default reviews
    this.seller = 'Demo Seller', // default seller
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final ratingJson = json['rating'] ?? {};
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] != null) ? (json['price'] as num).toDouble() : 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: (ratingJson['rate'] != null)
          ? (ratingJson['rate'] as num).toDouble()
          : 4.5,
      reviewCount: ratingJson['count'] ?? 10,
      seller: 'Demo Seller', // API doesn't provide seller
    );
  }
}
