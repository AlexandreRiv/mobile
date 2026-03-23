class CardModel {
  final String id;
  final String name;
  final String? image;
  String? get imageUrl => image;

  String getImageUrl({String quality = 'high', String extension = 'webp'}) {
    if (image == null) return '';
    return '$image/$quality.$extension';
  }

  final int? hp;
  final String? rarity;
  final List<String>? types;
  final String? localId;
  final String? category;
  final String? illustrator;
  final String? stage;
  final String? evolveFrom;
  final String? description;
  final String? regulationMark;
  final int? retreat;
  final String? setName;
  final CardPrice? price;
  final List<CardAttack> attacks;
  final List<CardWeakness> weaknesses;

  const CardModel({
    required this.id,
    required this.name,
    this.image,
    this.hp,
    this.rarity,
    this.types,
    this.localId,
    this.category,
    this.illustrator,
    this.stage,
    this.evolveFrom,
    this.description,
    this.regulationMark,
    this.retreat,
    this.setName,
    this.price,
    this.attacks = const [],
    this.weaknesses = const [],
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    final dynamic rawHp = json['hp'];
    final dynamic rawImage = json['image'];
    final dynamic rawRetreat = json['retreat'];
    final Map<String, dynamic>? setJson = json['set'] as Map<String, dynamic>?;
    final Map<String, dynamic>? pricingJson =
        json['pricing'] as Map<String, dynamic>?;

    return CardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: rawImage?.toString(),
      hp: rawHp is int ? rawHp : int.tryParse(rawHp?.toString() ?? ''),
      rarity: json['rarity'] as String?,
      types: (json['types'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      localId: json['localId'] as String?,
      category: json['category'] as String?,
      illustrator: json['illustrator'] as String?,
      stage: json['stage'] as String?,
      evolveFrom: json['evolveFrom'] as String?,
      description: json['description'] as String?,
      regulationMark: json['regulationMark'] as String?,
      retreat: rawRetreat is int
          ? rawRetreat
          : int.tryParse(rawRetreat?.toString() ?? ''),
      setName: setJson?['name'] as String?,
      price: CardPrice.fromPricingJson(pricingJson),
      attacks: (json['attacks'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(CardAttack.fromJson)
          .toList(),
      weaknesses: (json['weaknesses'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(CardWeakness.fromJson)
          .toList(),
    );
  }
}

class CardPrice {
  final String? unit;
  final double? average;
  final double? low;
  final double? trend;

  const CardPrice({
    this.unit,
    this.average,
    this.low,
    this.trend,
  });

  static CardPrice? fromPricingJson(Map<String, dynamic>? pricingJson) {
    if (pricingJson == null) return null;

    final Map<String, dynamic>? cardmarketJson =
        pricingJson['cardmarket'] as Map<String, dynamic>?;
    if (cardmarketJson == null) return null;

    return CardPrice(
      unit: cardmarketJson['unit'] as String?,
      average: _parseNum(cardmarketJson['avg']),
      low: _parseNum(cardmarketJson['low']),
      trend: _parseNum(cardmarketJson['trend']),
    );
  }

  static double? _parseNum(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '');
  }
}

class CardAttack {
  final String name;
  final List<String> cost;
  final String? effect;
  final String? damage;

  const CardAttack({
    required this.name,
    this.cost = const [],
    this.effect,
    this.damage,
  });

  factory CardAttack.fromJson(Map<String, dynamic> json) {
    return CardAttack(
      name: json['name'] as String? ?? 'Attaque',
      cost: (json['cost'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      effect: json['effect'] as String?,
      damage: json['damage']?.toString(),
    );
  }
}

class CardWeakness {
  final String type;
  final String value;

  const CardWeakness({required this.type, required this.value});

  factory CardWeakness.fromJson(Map<String, dynamic> json) {
    return CardWeakness(
      type: json['type']?.toString() ?? 'Inconnu',
      value: json['value']?.toString() ?? '-',
    );
  }
}
