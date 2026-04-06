import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/game_state.dart';
import 'package:sudoku/domain/move.dart';
import 'package:sudoku/domain/sudoku_board.dart';

class SudokuGameEngine {
  const SudokuGameEngine();

  GameState selectCell(GameState state, BoardPosition? position) {
    if (state.selectedCell == position) {
      return state;
    }

    return state.copyWith(selectedCell: position);
  }

  GameState toggleNoteMode(GameState state) {
    return state.copyWith(noteModeEnabled: !state.noteModeEnabled);
  }

  GameState applyDigit(
    GameState state,
    int digit, {
    BoardPosition? position,
  }) {
    return state.noteModeEnabled
        ? toggleNote(state, digit, position: position)
        : placeValue(state, digit, position: position);
  }

  GameState placeValue(
    GameState state,
    int value, {
    BoardPosition? position,
  }) {
    _validateDigit(value, name: 'value');

    final targetPosition = _resolvePosition(state, position);
    if (targetPosition == null || _isActionLocked(state)) {
      return state;
    }

    final cell = state.board.cellAt(targetPosition.row, targetPosition.col);
    if (cell.isGiven) {
      return state;
    }

    final solutionValue = _solutionValueAt(state, targetPosition);
    final alreadyHasValue = cell.userValue == value;
    if (alreadyHasValue && cell.notes.isEmpty) {
      return state;
    }

    final nextCell = cell.copyWith(
      userValue: value,
      notes: const <int>{},
    );
    final move = Move(
      type: MoveType.placeValue,
      position: targetPosition,
      previousCell: cell,
      nextCell: nextCell,
      mistakeDelta: alreadyHasValue ? 0 : (solutionValue == value ? 0 : 1),
    );

    return _applyMove(state, move);
  }

  GameState toggleNote(
    GameState state,
    int note, {
    BoardPosition? position,
  }) {
    _validateDigit(note, name: 'note');

    final targetPosition = _resolvePosition(state, position);
    if (targetPosition == null || _isActionLocked(state)) {
      return state;
    }

    final cell = state.board.cellAt(targetPosition.row, targetPosition.col);
    if (cell.isGiven || cell.userValue != null) {
      return state;
    }

    final updatedNotes = Set<int>.from(cell.notes);
    if (!updatedNotes.remove(note)) {
      updatedNotes.add(note);
    }

    final nextCell = cell.copyWith(notes: updatedNotes);
    if (nextCell == cell) {
      return state;
    }

    final move = Move(
      type: MoveType.toggleNote,
      position: targetPosition,
      previousCell: cell,
      nextCell: nextCell,
    );

    return _applyMove(state, move);
  }

  GameState erase(
    GameState state, {
    BoardPosition? position,
  }) {
    final targetPosition = _resolvePosition(state, position);
    if (targetPosition == null || _isActionLocked(state)) {
      return state;
    }

    final cell = state.board.cellAt(targetPosition.row, targetPosition.col);
    if (cell.isGiven || (cell.userValue == null && cell.notes.isEmpty)) {
      return state;
    }

    final move = Move(
      type: MoveType.erase,
      position: targetPosition,
      previousCell: cell,
      nextCell: cell.copyWith(
        userValue: null,
        notes: const <int>{},
      ),
    );

    return _applyMove(state, move);
  }

  GameState undo(GameState state) {
    if (state.undoStack.isEmpty) {
      return state;
    }

    final lastMove = state.undoStack.last;
    final updatedMistakes = state.mistakesUsed - lastMove.mistakeDelta;
    if (updatedMistakes < 0) {
      throw StateError('Undo would produce a negative mistake count.');
    }

    final updatedBoard = state.board.copyWithCell(lastMove.previousCell);
    final updatedUndoStack = state.undoStack
        .sublist(0, state.undoStack.length - 1)
        .toList(growable: false);

    final updatedState = state.copyWith(
      board: updatedBoard,
      mistakesUsed: updatedMistakes,
      undoStack: updatedUndoStack,
    );

    return _withDerivedStatus(updatedState);
  }

  GameState _applyMove(GameState state, Move move) {
    final updatedState = state.copyWith(
      board: state.board.copyWithCell(move.nextCell),
      mistakesUsed: state.mistakesUsed + move.mistakeDelta,
      undoStack: [...state.undoStack, move],
    );

    return _withDerivedStatus(updatedState);
  }

  GameState _withDerivedStatus(GameState state) {
    final isComplete = _isBoardComplete(state.board, state.solution);
    final isGameOver = isComplete || state.mistakesUsed >= state.maxMistakes;

    return state.copyWith(
      isComplete: isComplete,
      isGameOver: isGameOver,
    );
  }

  bool _isActionLocked(GameState state) {
    return state.isComplete || state.isGameOver;
  }

  BoardPosition? _resolvePosition(GameState state, BoardPosition? position) {
    return position ?? state.selectedCell;
  }

  int _solutionValueAt(GameState state, BoardPosition position) {
    final solution = state.solution;
    if (solution == null) {
      throw StateError('A solution board is required for value placement.');
    }

    final solutionValue = solution.cellAt(position.row, position.col).value;
    if (solutionValue == null) {
      throw StateError('Solution board cells must all contain values.');
    }

    return solutionValue;
  }
}

bool _isBoardComplete(SudokuBoard board, SudokuBoard? solution) {
  if (solution == null) {
    return false;
  }

  for (final cell in board.cells) {
    final solvedValue = solution.cellAt(cell.row, cell.col).value;
    if (solvedValue == null || cell.value != solvedValue) {
      return false;
    }
  }

  return true;
}

void _validateDigit(int value, {required String name}) {
  if (value < 1 || value > 9) {
    throw ArgumentError.value(value, name, 'Must be between 1 and 9.');
  }
}
