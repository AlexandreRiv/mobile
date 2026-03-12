class SetModel {
  final String id;
  final String name;
  final String? logo;
  final int? cardCount;

  const SetModel({
    required this.id,
    required this.name,
    this.logo,
    this.cardCount,
  });

  factory SetModel.fromJson(Map<String, dynamic> json) {
    return SetModel(
      id: json['id'] as String,
      name: json['name'] as String,
      logo: json['logo'] as String?,
      cardCount: json['cardCount'] as int?,
    );
  }
}

