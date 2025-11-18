class Course {
  final String title;
  final String author;
  final String duration;
  final String price;
  final String originalPrice;
  final double rating;
  final int reviews;
  final String tag;
  final String image;

  Course({
    required this.title,
    required this.author,
    required this.duration,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.tag,
    required this.image,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
    title: json['title'],
    author: json['author'],
    duration: json['duration'],
    price: json['price'],
    originalPrice: json['originalPrice'],
    rating: (json['rating'] as num).toDouble(),
    reviews: json['reviews'],
    tag: json['tag'],
    image: json['image'],
  );
}
