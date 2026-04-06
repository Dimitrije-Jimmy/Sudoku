import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/game_state.dart';
import 'package:sudoku/domain/move.dart';
import 'package:sudoku/domain/sudoku_board.dart';
import 'package:sudoku/domain/sudoku_cell.dart';

void main() {
  test('initial creates a default state with an empty board', () {
    final solution = SudokuBoard(
      cells: [
        for (var row = 0; row < 9; row += 1)
          for (var col = 0; col < 9; col += 1)
            SudokuCell(row: row, col: col, givenValue: 1),
      ],
    );
    final gameState = GameState.initial(
      solution: solution,
      puzzleId: 'easy-001',
      difficulty: GameDifficulty.easy,
    );

    expect(gameState.puzzleId, 'easy-001');
    expect(gameState.difficulty, GameDifficulty.easy);
    expect(gameState.solution, solution);
    expect(gameState.board.cells, hasLength(81));
    expect(gameState.mistakesUsed, 0);
    expect(gameState.undoStack, isEmpty);
  });

  test('copyWith updates selected cell and undo stack', () {
    final initialState = GameState.initial();
    final move = Move(
      type: MoveType.toggleNote,
      position: BoardPosition(row: 4, col: 5),
      previousCell: SudokuCell(row: 4, col: 5),
      nextCell: SudokuCell(row: 4, col: 5, notes: {2, 8}),
    );

    final updatedState = initialState.copyWith(
      selectedCell: BoardPosition(row: 4, col: 5),
      undoStack: [move],
      noteModeEnabled: true,
    );

    expect(updatedState.selectedCell, BoardPosition(row: 4, col: 5));
    expect(updatedState.undoStack, [move]);
    expect(updatedState.noteModeEnabled, isTrue);
  });

  test('rejects an invalid mistake cap', () {
    expect(
      () => GameState.initial(maxMistakes: 0),
      throwsArgumentError,
    );
  });
}
