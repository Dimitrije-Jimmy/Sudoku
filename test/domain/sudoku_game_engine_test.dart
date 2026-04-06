import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/game_state.dart';
import 'package:sudoku/domain/move.dart';
import 'package:sudoku/domain/sudoku_board.dart';
import 'package:sudoku/domain/sudoku_cell.dart';
import 'package:sudoku/domain/sudoku_game_engine.dart';

void main() {
  const engine = SudokuGameEngine();

  test('user value placement updates an editable cell', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
    );

    final updatedState = engine.placeValue(state, 4);

    expect(updatedState.board.cellAt(0, 2).userValue, 4);
    expect(updatedState.mistakesUsed, 0);
    expect(updatedState.undoStack, hasLength(1));
    expect(updatedState.undoStack.single.type, MoveType.placeValue);
  });

  test('note toggling works and does not count as a mistake', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
    );

    final noteModeState = engine.toggleNoteMode(state);
    final withNote = engine.applyDigit(noteModeState, 5);
    final withoutNote = engine.applyDigit(withNote, 5);

    expect(withNote.board.cellAt(0, 2).notes, {5});
    expect(withNote.mistakesUsed, 0);
    expect(withoutNote.board.cellAt(0, 2).notes, isEmpty);
    expect(withoutNote.mistakesUsed, 0);
  });

  test('givens cannot be edited', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 0),
    );

    final afterValueAttempt = engine.placeValue(state, 9);
    final afterNoteAttempt = engine.toggleNote(state, 3);
    final afterEraseAttempt = engine.erase(state);

    expect(afterValueAttempt, state);
    expect(afterNoteAttempt, state);
    expect(afterEraseAttempt, state);
  });

  test('undo reverts the last move and any mistake it applied', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
      maxMistakes: 3,
    );

    final withMistake = engine.placeValue(state, 9);
    final undone = engine.undo(withMistake);

    expect(withMistake.mistakesUsed, 1);
    expect(undone.board.cellAt(0, 2).value, isNull);
    expect(undone.mistakesUsed, 0);
    expect(undone.undoStack, isEmpty);
    expect(undone.isGameOver, isFalse);
  });

  test('mistakes increment only on wrong value placements', () {
    final initialState = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
    );

    final withWrongValue = engine.placeValue(initialState, 9);
    final withNotes = engine.toggleNoteMode(initialState);
    final afterNote = engine.applyDigit(withNotes, 4);
    final afterErase = engine.erase(withWrongValue);

    expect(withWrongValue.mistakesUsed, 1);
    expect(afterNote.mistakesUsed, 0);
    expect(afterErase.mistakesUsed, 1);
  });

  test('completion is detected when the final correct value is placed', () {
    final nearlyCompleteState = _buildState(
      selectedCell: BoardPosition(row: 8, col: 8),
      boardOverrides: {
        const _CellOverride(8, 8): SudokuCell(row: 8, col: 8),
      },
      fillWithSolutionValues: true,
    );

    final completedState = engine.placeValue(nearlyCompleteState, 9);

    expect(completedState.isComplete, isTrue);
    expect(completedState.isGameOver, isTrue);
    expect(completedState.board.cellAt(8, 8).userValue, 9);
  });

  test('reaching the mistake cap ends the game', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
      maxMistakes: 1,
    );

    final updatedState = engine.placeValue(state, 9);

    expect(updatedState.mistakesUsed, 1);
    expect(updatedState.isGameOver, isTrue);
    expect(updatedState.isComplete, isFalse);
  });

  test('erase clears notes and user values from editable cells', () {
    final state = _buildState(
      selectedCell: BoardPosition(row: 0, col: 2),
      boardOverrides: {
        const _CellOverride(0, 2): SudokuCell(
          row: 0,
          col: 2,
          userValue: 4,
          notes: {1, 2},
        ),
      },
    );

    final updatedState = engine.erase(state);

    expect(updatedState.board.cellAt(0, 2).userValue, isNull);
    expect(updatedState.board.cellAt(0, 2).notes, isEmpty);
    expect(updatedState.undoStack.single.type, MoveType.erase);
  });
}

GameState _buildState({
  BoardPosition? selectedCell,
  Map<_CellOverride, SudokuCell> boardOverrides = const {},
  bool fillWithSolutionValues = false,
  int maxMistakes = 3,
}) {
  const solutionValues = [
    [5, 3, 4, 6, 7, 8, 9, 1, 2],
    [6, 7, 2, 1, 9, 5, 3, 4, 8],
    [1, 9, 8, 3, 4, 2, 5, 6, 7],
    [8, 5, 9, 7, 6, 1, 4, 2, 3],
    [4, 2, 6, 8, 5, 3, 7, 9, 1],
    [7, 1, 3, 9, 2, 4, 8, 5, 6],
    [9, 6, 1, 5, 3, 7, 2, 8, 4],
    [2, 8, 7, 4, 1, 9, 6, 3, 5],
    [3, 4, 5, 2, 8, 6, 1, 7, 9],
  ];

  final solution = SudokuBoard(
    cells: [
      for (var row = 0; row < 9; row += 1)
        for (var col = 0; col < 9; col += 1)
          SudokuCell(
            row: row,
            col: col,
            givenValue: solutionValues[row][col],
          ),
    ],
  );

  final cells = <SudokuCell>[
    for (var row = 0; row < 9; row += 1)
      for (var col = 0; col < 9; col += 1)
        _buildBoardCell(
          row: row,
          col: col,
          solutionValue: solutionValues[row][col],
          override: boardOverrides[_CellOverride(row, col)],
          fillWithSolutionValues: fillWithSolutionValues,
        ),
  ];

  return GameState.initial(
    board: SudokuBoard(cells: cells),
    solution: solution,
    selectedCell: selectedCell,
    maxMistakes: maxMistakes,
  );
}

SudokuCell _buildBoardCell({
  required int row,
  required int col,
  required int solutionValue,
  required SudokuCell? override,
  required bool fillWithSolutionValues,
}) {
  if (override != null) {
    return override;
  }

  if (row == 0 && col < 2) {
    return SudokuCell(
      row: row,
      col: col,
      givenValue: row == 0 && col == 0 ? 5 : 3,
    );
  }

  if (fillWithSolutionValues) {
    return SudokuCell(
      row: row,
      col: col,
      userValue: solutionValue,
    );
  }

  return SudokuCell(row: row, col: col);
}

class _CellOverride {
  const _CellOverride(this.row, this.col);

  final int row;
  final int col;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is _CellOverride && other.row == row && other.col == col;
  }

  @override
  int get hashCode => Object.hash(row, col);
}
