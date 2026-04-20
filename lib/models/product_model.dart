class ProductModel {
  final int id;
  final String title;
  final String imageUrl;
  final String description;
  final double price;
  final String category;
  final double rating;
  final bool isNew;
  final int discountPercent;

  ProductModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.isNew,
    required this.discountPercent,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      rating: (json['rating'] as num).toDouble(),
      isNew: json['isNew'],
      discountPercent: json['discountPercent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'description': description,
      'price': price,
      'category': category,
      'rating': rating,
      'isNew': isNew,
      'discountPercent': discountPercent,
    };
  }
}