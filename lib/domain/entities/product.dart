class Product {
  final String id;
  String name;
  String category;
  double price;
  String emoji;
  String description;
  String? imagePath; 

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.emoji,
    required this.description,
    this.imagePath, 
  });
}