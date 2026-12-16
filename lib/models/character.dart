class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String originName;
  final String locationName;
  final String image;
  final int episodeCount;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.originName,
    required this.locationName,
    required this.image,
    required this.episodeCount,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    final origin = json['origin'] as Map<String, dynamic>?;
    final location = json['location'] as Map<String, dynamic>?;
    final episodes = json['episode'] as List<dynamic>?;

    return Character(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Desconocido',
      status: json['status'] as String? ?? 'unknown',
      species: json['species'] as String? ?? 'Desconocida',
      type: (json['type'] as String?)?.isNotEmpty == true
          ? json['type'] as String
          : 'Estándar',
      gender: json['gender'] as String? ?? 'unknown',
      originName: origin?['name'] as String? ?? 'Origen desconocido',
      locationName: location?['name'] as String? ?? 'Ubicación desconocida',
      image: json['image'] as String? ?? '',
      episodeCount: episodes?.length ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'type': type,
      'gender': gender,
      'origin': {'name': originName},
      'location': {'name': locationName},
      'image': image,
      'episodeCount': episodeCount,
    };
  }
}