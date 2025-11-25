import 'package:flutter/material.dart';

class PointsViewModel extends ChangeNotifier {
  int teamA = 0;
  int teamB = 0;

  void addA(int points) {
    teamA += points;
    notifyListeners();
  }

  void addB(int points) {
    teamB += points;
    notifyListeners();
  }

  void reset() {
    teamA = 0;
    teamB = 0;
    notifyListeners();
  }
}
