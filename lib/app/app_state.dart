import 'package:flutter/foundation.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';

class AppStateController extends ChangeNotifier {
  GameDifficulty? _selectedDifficulty;
  GameSessionController? _currentGameSession;

  GameDifficulty? get selectedDifficulty => _selectedDifficulty;

  GameSessionController? get currentGameSession => _currentGameSession;

  bool get hasInProgressGame =>
      _currentGameSession != null && !_currentGameSession!.isGameOver;

  String get selectedDifficultyLabel =>
      _selectedDifficulty?.label ?? 'No difficulty selected';

  void startGame(GameDifficulty difficulty) {
    _detachCurrentGameSession();
    _currentGameSession?.dispose();
    _selectedDifficulty = difficulty;
    _currentGameSession = GameSessionController.demo(difficulty: difficulty);
    _attachCurrentGameSession();
    notifyListeners();
  }

  @override
  void dispose() {
    _detachCurrentGameSession();
    _currentGameSession?.dispose();
    super.dispose();
  }

  void _attachCurrentGameSession() {
    _currentGameSession?.addListener(_handleCurrentGameChanged);
  }

  void _detachCurrentGameSession() {
    _currentGameSession?.removeListener(_handleCurrentGameChanged);
  }

  void _handleCurrentGameChanged() {
    notifyListeners();
  }
}
