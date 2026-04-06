import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/move.dart';
import 'package:sudoku/domain/sudoku_board.dart';

const Object _unsetGameStateField = Object();

class GameState {
  GameState({
    required this.board,
    this.solution,
    this.selectedCell,
    this.puzzleId,
    this.difficulty,
    this.elapsedTime = Duration.zero,
    this.mistakesUsed = 0,
    this.maxMistakes = 3,
    this.noteModeEnabled = false,
    List<Move> undoStack = const [],
    this.isComplete = false,
    this.isGameOver = false,
  }) : undoStack = List.unmodifiable(undoStack) {
    if (mistakesUsed < 0) {
      throw ArgumentError.value(
        mistakesUsed,
        'mistakesUsed',
        'Must be zero or greater.',
      );
    }

    if (maxMistakes <= 0) {
      throw ArgumentError.value(
        maxMistakes,
        'maxMistakes',
        'Must be greater than zero.',
      );
    }
  }

  final SudokuBoard board;
  final SudokuBoard? solution;
  final BoardPosition? selectedCell;
  final String? puzzleId;
  final GameDifficulty? difficulty;
  final Duration elapsedTime;
  final int mistakesUsed;
  final int maxMistakes;
  final bool noteModeEnabled;
  final List<Move> undoStack;
  final bool isComplete;
  final bool isGameOver;

  factory GameState.initial({
    SudokuBoard? board,
    SudokuBoard? solution,
    BoardPosition? selectedCell,
    String? puzzleId,
    GameDifficulty? difficulty,
    int maxMistakes = 3,
  }) {
    return GameState(
      board: board ?? SudokuBoard.empty(),
      solution: solution,
      selectedCell: selectedCell,
      puzzleId: puzzleId,
      difficulty: difficulty,
      maxMistakes: maxMistakes,
    );
  }

  GameState copyWith({
    SudokuBoard? board,
    Object? solution = _unsetGameStateField,
    Object? selectedCell = _unsetGameStateField,
    Object? puzzleId = _unsetGameStateField,
    Object? difficulty = _unsetGameStateField,
    Duration? elapsedTime,
    int? mistakesUsed,
    int? maxMistakes,
    bool? noteModeEnabled,
    List<Move>? undoStack,
    bool? isComplete,
    bool? isGameOver,
  }) {
    return GameState(
      board: board ?? this.board,
      solution: identical(solution, _unsetGameStateField)
          ? this.solution
          : solution as SudokuBoard?,
      selectedCell: identical(selectedCell, _unsetGameStateField)
          ? this.selectedCell
          : selectedCell as BoardPosition?,
      puzzleId: identical(puzzleId, _unsetGameStateField)
          ? this.puzzleId
          : puzzleId as String?,
      difficulty: identical(difficulty, _unsetGameStateField)
          ? this.difficulty
          : difficulty as GameDifficulty?,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      mistakesUsed: mistakesUsed ?? this.mistakesUsed,
      maxMistakes: maxMistakes ?? this.maxMistakes,
      noteModeEnabled: noteModeEnabled ?? this.noteModeEnabled,
      undoStack: undoStack ?? this.undoStack,
      isComplete: isComplete ?? this.isComplete,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is GameState &&
        other.board == board &&
        other.solution == solution &&
        other.selectedCell == selectedCell &&
        other.puzzleId == puzzleId &&
        other.difficulty == difficulty &&
        other.elapsedTime == elapsedTime &&
        other.mistakesUsed == mistakesUsed &&
        other.maxMistakes == maxMistakes &&
        other.noteModeEnabled == noteModeEnabled &&
        _listEquals(other.undoStack, undoStack) &&
        other.isComplete == isComplete &&
        other.isGameOver == isGameOver;
  }

  @override
  int get hashCode {
    return Object.hash(
      board,
      solution,
      selectedCell,
      puzzleId,
      difficulty,
      elapsedTime,
      mistakesUsed,
      maxMistakes,
      noteModeEnabled,
      Object.hashAll(undoStack),
      isComplete,
      isGameOver,
    );
  }
}

bool _listEquals(List<Object?> left, List<Object?> right) {
  if (left.length != right.length) {
    return false;
  }

  for (var index = 0; index < left.length; index += 1) {
    if (left[index] != right[index]) {
      return false;
    }
  }

  return true;
}
