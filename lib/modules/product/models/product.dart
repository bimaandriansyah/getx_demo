class Product {
  const Product({this.id, required this.title, required this.price, this.thumbnail = ''});

  final int? id; // null untuk produk baru yang belum dikirim ke server
  final String title;
  final num price;
  final String thumbnail;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int?,
        title: json['title'] as String,
        price: json['price'] as num,
        thumbnail: json['thumbnail'] as String? ?? '',
      );

  // Data yang dikirim ke server saat POST dan PUT.
  Map<String, dynamic> toJson() => {'title': title, 'price': price};
}
