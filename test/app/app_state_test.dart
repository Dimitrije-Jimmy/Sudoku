import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/app/app_state.dart';
import 'package:sudoku/core/game_difficulty.dart';

void main() {
  test('startGame stores the selected difficulty', () {
    final appState = AppStateController();

    appState.startGame(GameDifficulty.hard);

    expect(appState.selectedDifficulty, GameDifficulty.hard);
    expect(appState.selectedDifficultyLabel, 'Hard');
    expect(appState.currentGameSession, isNotNull);
    expect(appState.currentGameSession!.difficulty, GameDifficulty.hard);
    expect(appState.hasInProgressGame, isTrue);
  });
}
