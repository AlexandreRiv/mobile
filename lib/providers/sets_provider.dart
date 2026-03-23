import 'package:flutter/material.dart';

import '../models/set_model.dart';
import '../services/api_service.dart';

enum SetsStatus { initial, loading, loaded, error }

class SetsProvider extends ChangeNotifier {
  SetsStatus _status = SetsStatus.initial;
  List<SetModel> _sets = [];
  String? _errorMessage;

  SetsStatus get status => _status;
  List<SetModel> get sets => _sets;
  String? get errorMessage => _errorMessage;

  Future<void> loadSets() async {
    _status = SetsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _sets = await ApiService.fetchSets();
      _status = SetsStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _status = SetsStatus.error;
    }

    notifyListeners();
  }
}

