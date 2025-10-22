class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final double discountPercentage;
  final List<String> images;
  final String? warrantyInfo;
  final String? shippingInfo;
  final String? returnPolicy;
  final int? minOrderQuantity;
  final List<Map<String, dynamic>>? reviews;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.discountPercentage,
    required this.images,
    this.warrantyInfo,
    this.shippingInfo,
    this.returnPolicy,
    this.minOrderQuantity,
    this.reviews,
  });

  factory ProductModel.fromDummyJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] is num)
          ? (json['price'] as num).toDouble()
          : double.tryParse('${json['price']}') ?? 0.0,
      rating: (json['rating'] is num)
          ? (json['rating'] as num).toDouble()
          : double.tryParse('${json['rating']}') ?? 0.0,
      stock: json['stock'] ?? 0,
      discountPercentage: (json['discountPercentage'] is num)
          ? (json['discountPercentage'] as num).toDouble()
          : double.tryParse('${json['discountPercentage']}') ?? 0.0,
      images: (json['images'] != null && json['images'] is List)
          ? List<String>.from(json['images'].map((e) => e.toString()))
          : (json['thumbnail'] != null ? [json['thumbnail'].toString()] : []),
      warrantyInfo: "1 Year Warranty",
      shippingInfo: "Free shipping within 5-7 days",
      returnPolicy: "7-day easy return",
      minOrderQuantity: 1,
      reviews: [
        {
          "reviewerName": "John Doe",
          "comment": "Excellent quality and fast delivery!",
          "rating": 5
        },
        {
          "reviewerName": "Jane Smith",
          "comment": "Product matches description perfectly.",
          "rating": 4
        },
      ],
    );
  }

  factory ProductModel.fromFakeStore(Map<String, dynamic> json) {
    double parsedRating = 0.0;
    if (json['rating'] is Map) {
      final rate = json['rating']['rate'];
      if (rate is num) parsedRating = rate.toDouble();
    } else if (json['rating'] is num) {
      parsedRating = (json['rating'] as num).toDouble();
    }

    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] is num)
          ? (json['price'] as num).toDouble()
          : double.tryParse('${json['price']}') ?? 0.0,
      rating: parsedRating,
      stock: 10,
      discountPercentage: 0.0,
      images: [json['image']?.toString() ?? ''],
      warrantyInfo: "6 Months Warranty",
      shippingInfo: "Ships within 3-5 days",
      returnPolicy: "Return within 10 days",
      minOrderQuantity: 1,
      reviews: [
        {
          "reviewerName": "David Miller",
          "comment": "Nice quality for the price.",
          "rating": 4
        },
      ],
    );
  }
}
