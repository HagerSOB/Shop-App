class ProductModle {
  final dynamic id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModle ? rating;
  final String category;

  ProductModle({
    required this.description,
    required this.image,
    required this.id,
    required this.title,
    required this.price,
     this.rating,
    required this.category,
  });

  factory ProductModle.fromJson(Map<String, dynamic> jsonData) {
    return ProductModle(
      description: jsonData["description"],
      image: jsonData["image"],
      id: jsonData["id"],
      title: jsonData["title"],
      price: (jsonData["price"] as num).toDouble(), // تحويل للـ double
      rating: RatingModle.fromJson(jsonData["rating"]),
      category: jsonData["category"]
    );
  }
}

class RatingModle {
  final double rate;
  final int count;

  RatingModle({required this.rate, required this.count});

  factory RatingModle.fromJson(Map<String, dynamic> jsonData) {
    return RatingModle(
      rate: (jsonData["rate"] as num).toDouble(),
      count: jsonData["count"],
    );
  }
}
