import 'package:flutter/material.dart';
import '../model/player.dart';

class MercatoViewModel extends ChangeNotifier {
  final List<Player> _mercato = [];

  List<Player> get mercato => List.unmodifiable(_mercato);

  void addToMercato(Player p) {
    _mercato.add(p);
    notifyListeners();
  }

  void removeFromMercatoById(int id) {
    _mercato.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  void clear() {
    _mercato.clear();
    notifyListeners();
  }
}
