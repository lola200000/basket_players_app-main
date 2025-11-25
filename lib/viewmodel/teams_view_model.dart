import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/player.dart';

class TeamViewModel extends ChangeNotifier {
  List<Player> players = [];
  List<Player> mercato = [];

  void moveToMercato(Player p) {
    players.removeWhere((p) => p.id == p.id);
    mercato.add(p);
    notifyListeners();
  }

  void removePlayerById(int id) {
    players.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Future<void> fetchPlayers(int teamId) async {
    final url = Uri.parse("https://dummyjson.com/users");
    final response = await http.get(url);

    final data = jsonDecode(response.body);
    final List users = data["users"];

    List<Player> allPlayers = users.map((e) => Player.fromJson(e)).toList();

    players = allPlayers.where((p) {
      if (teamId == 1) {
        return p.id % 2 == 0; // paire
      } else {
        return p.id % 2 != 0; // impaire
      }
    }).toList();

    notifyListeners();
  }
}
