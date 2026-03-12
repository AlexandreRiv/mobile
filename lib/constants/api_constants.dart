class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.tcgdex.net/v2/fr';

  // Endpoints
  static const String sets = '/sets';
  static String setById(String setId) => '/sets/$setId';
  static String cardById(String cardId) => '/cards/$cardId';

  // Extension par défaut au lancement
  static const String defaultSetId = 'swsh1';
}

