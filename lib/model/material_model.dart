class MaterialModel {
  final String title;
  final String brand;
  final String price;
  final String originalPrice;
  final double rating;
  final int reviews;
  final String tag;
  final String image;

  MaterialModel({
    required this.title,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.tag,
    required this.image,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) => MaterialModel(
        title: json['title'],
        brand: json['brand'],
        price: json['price'],
        originalPrice: json['originalPrice'],
        rating: (json['rating'] as num).toDouble(),
        reviews: json['reviews'],
        tag: json['tag'],
        image: json['image'],
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'brand': brand,
        'price': price,
        'originalPrice': originalPrice,
        'rating': rating,
        'reviews': reviews,
        'tag': tag,
        'image': image,
      };
}
