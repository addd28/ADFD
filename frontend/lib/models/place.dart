/// Data model representing a travel destination returned by `getAllPlace`.
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.isFavorite,
    required this.category,
    this.description = '',
  });

  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final bool isFavorite;
  final String category;
  final String description;

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isFavorite: (json['isFavorite'] as bool?) ?? false,
      category: (json['category'] as String?) ?? 'All',
      description: (json['description'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'isFavorite': isFavorite,
      'category': category,
      'description': description,
    };
  }

  Place copyWith({
    int? id,
    String? name,
    String? imageUrl,
    double? rating,
    bool? isFavorite,
    String? category,
    String? description,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      isFavorite: isFavorite ?? this.isFavorite,
      category: category ?? this.category,
      description: description ?? this.description,
    );
  }
}
