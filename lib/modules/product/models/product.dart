class Product {
  const Product({required this.title, required this.price, required this.thumbnail});

  final String title;
  final num price;
  final String thumbnail;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        title: json['title'] as String,
        price: json['price'] as num,
        thumbnail: json['thumbnail'] as String,
      );
}
