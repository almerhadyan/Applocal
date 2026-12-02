import 'package:flutter/foundation.dart';

import '../models/destination.dart';

class TravelStore extends ChangeNotifier {
  TravelStore._();

  static final TravelStore instance = TravelStore._();

  final Map<String, Destination> _favorites = {};
  final List<Destination> _history = [];
  String _userName = 'Raka Pratama';

  List<Destination> get favorites => List.unmodifiable(_favorites.values);
  List<Destination> get history => List.unmodifiable(_history);
  String get userName => _userName;
  String get userEmail => 'raka.pratama@jelajah.id';

  void updateUserName(String name) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty || trimmedName == _userName) return;
    _userName = trimmedName;
    notifyListeners();
  }

  bool isFavorite(Destination destination) =>
      _favorites.containsKey(destination.name);

  void toggleFavorite(Destination destination) {
    if (isFavorite(destination)) {
      _favorites.remove(destination.name);
    } else {
      _favorites[destination.name] = destination;
    }
    notifyListeners();
  }

  void recordVisit(Destination destination) {
    _history.removeWhere((item) => item.name == destination.name);
    _history.insert(0, destination);
    notifyListeners();
  }
}
