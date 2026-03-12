class CardModel {
  final String id;
  final String name;
  final String? image;
  final int? hp;
  final String? rarity;
  final List<String>? types;

  const CardModel({
    required this.id,
    required this.name,
    this.image,
    this.hp,
    this.rarity,
    this.types,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String?,
      hp: json['hp'] as int?,
      rarity: json['rarity'] as String?,
      types: (json['types'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

