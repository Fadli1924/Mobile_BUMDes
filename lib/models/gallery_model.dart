class GalleryModel {
  final int id;
  final String title;
  final String imageUrl;
  final String category;
  final DateTime createdAt;

  GalleryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.createdAt,
  });

  factory GalleryModel.fromJson(Map<String, dynamic> json) {
    return GalleryModel(
      id: json['id'] as int,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
