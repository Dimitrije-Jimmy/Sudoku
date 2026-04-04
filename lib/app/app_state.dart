import 'package:flutter/foundation.dart';
import 'package:sudoku/core/game_difficulty.dart';

class AppStateController extends ChangeNotifier {
  GameDifficulty? _selectedDifficulty;

  GameDifficulty? get selectedDifficulty => _selectedDifficulty;

  String get selectedDifficultyLabel =>
      _selectedDifficulty?.label ?? 'No difficulty selected';

  void startGame(GameDifficulty difficulty) {
    if (_selectedDifficulty == difficulty) {
      return;
    }

    _selectedDifficulty = difficulty;
    notifyListeners();
  }
}
