import 'package:flutter/material.dart';

import '../models/card_model.dart';
import '../services/api_service.dart';


enum CardsStatus { initial, loading, loaded, error }

/// Provider class to manage the state of the cards.
class CardsProvider extends ChangeNotifier {
  CardsStatus _status = CardsStatus.initial;
  List<CardModel> _cards = [];
  String? _errorMessage;
  String? _currentSetId;

  // Getters to access private variables
  CardsStatus get status => _status;
  List<CardModel> get cards => _cards;
  String? get errorMessage => _errorMessage;
  String? get currentSetId => _currentSetId;

  Future<void> loadCards(String setId) async {
    _currentSetId = setId;
    _status = CardsStatus.loading;
    _cards = [];
    _errorMessage = null;
    notifyListeners(); // Notify UI to show loading state

    try {
      // Fetch cards from the API service
      _cards = await ApiService.fetchCards(setId);
      _status = CardsStatus.loaded;
    } catch (e) {
      // Handle any errors during fetch
      _errorMessage = e.toString();
      _status = CardsStatus.error;
    }

    notifyListeners();
  }
}
