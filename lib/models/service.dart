class Service {
  final String id;
  final String category;
  final String name;
  final String description;
  final String imageUrl;
  final List<Map<String, dynamic>> offers;

  double rating;
  int ratingCount;

  Service({
    required this.id,
    required this.category,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.offers,
    this.rating = 0,
    this.ratingCount = 0,
  });
}
