class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    required this.reviewsCount,
  });

  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String brand;
  final String category;
  final String thumbnail;
  final List<String> images;

  final int reviewsCount;

  String get imageUrl => images.isNotEmpty ? images.first : thumbnail;

  bool get isInStock => stock > 0;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final reviews = json['reviews'];
    final images = json['images'];

    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? 'Unknown Product',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: json['brand'] as String? ?? 'Unknown',
      category: json['category'] as String? ?? '',
      thumbnail: json['thumbnail'] as String? ?? '',
      images: images is List
          ? images.map((image) => image.toString()).toList()
          : const <String>[],
      reviewsCount: reviews is List ? reviews.length : 0,
    );
  }
}

