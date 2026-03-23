class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.tcgdex.net/v2/fr';


  static const String sets = '/sets';
  static String setById(String setId) => '/sets/$setId';
  static String cardById(String cardId) => '/cards/$cardId';

  static const String defaultSetId = 'swsh1';
}

