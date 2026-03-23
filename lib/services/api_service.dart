import 'dart:convert';
import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../models/card_model.dart';
import '../models/set_model.dart';

class ApiService {
  ApiService._();

  static final _client = http.Client();

  static Uri _uri(String path) =>
      Uri.parse('${ApiConstants.baseUrl}$path');

  /// Récupère la liste de toutes les extensions.
  static Future<List<SetModel>> fetchSets() async {
    final response = await _client.get(_uri(ApiConstants.sets));
    if (response.statusCode != 200) {
      throw Exception('Erreur fetchSets : ${response.statusCode}');
    }
    final List<dynamic> json = jsonDecode(response.body) as List<dynamic>;
    return json
        .map((e) => SetModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Récupère les cartes d'une extension via son [setId].
  static Future<List<CardModel>> fetchCards(String setId) async {
    final response = await _client.get(_uri(ApiConstants.setById(setId)));
    if (response.statusCode != 200) {
      throw Exception('Erreur fetchCards : ${response.statusCode}');
    }
    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> cards = json['cards'] as List<dynamic>;
    return cards
        .map((e) => CardModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Récupère le détail complet d'une carte via son [cardId].
  static Future<CardModel> fetchCard(String cardId) async {
    final response = await _client.get(_uri(ApiConstants.cardById(cardId)));
    if (response.statusCode != 200) {
      throw Exception('Erreur fetchCard : ${response.statusCode}');
    }
    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;
    return CardModel.fromJson(json);
  }
}

