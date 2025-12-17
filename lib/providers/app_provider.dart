import 'package:flutter/foundation.dart';
import '../models/item.dart';

class AppProvider with ChangeNotifier {
  final List<Item> _favorites = [];

  List<Item> get favorites => _favorites;

  void toggleFavorite(Item item) {
    if (_favorites.contains(item)) {
      _favorites.remove(item);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }
}