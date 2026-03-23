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

    final dynamic rawCount = json['cardCount'];
    int? count;
    if (rawCount is Map<String, dynamic>) {
      count = (rawCount['official'] ?? rawCount['total']) as int?;
    } else if (rawCount is int) {
      count = rawCount;
    }


    final dynamic rawLogo = json['logo'];
    final String? logo =
        rawLogo != null ? '${rawLogo.toString()}.png' : null;

    return SetModel(
      id: json['id'] as String,
      name: json['name'] as String,
      logo: logo,
      cardCount: count,
    );
  }
}
