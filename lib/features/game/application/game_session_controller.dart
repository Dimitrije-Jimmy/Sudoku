import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/game_state.dart';
import 'package:sudoku/domain/sudoku_board.dart';
import 'package:sudoku/domain/sudoku_cell.dart';
import 'package:sudoku/domain/sudoku_game_engine.dart';

class GameSessionController extends ChangeNotifier {
  GameSessionController({
    required this.difficulty,
    required GameState initialState,
    SudokuGameEngine engine = const SudokuGameEngine(),
    this.restrictInvalidNotes = false,
    this.startTimer = true,
  }) : _state = initialState,
       _engine = engine {
    if (startTimer) {
      _startTimer();
    }
  }

  factory GameSessionController.demo({
    required GameDifficulty difficulty,
  }) {
    const solutionRows = [
      '534678912',
      '672195348',
      '198342567',
      '859761423',
      '426853791',
      '713924856',
      '961537284',
      '287419635',
      '345286179',
    ];

    const puzzleRows = [
      '53..7....',
      '6..195...',
      '.98....6.',
      '8...6...3',
      '4..8.3..1',
      '7...2...6',
      '.6....28.',
      '...419..5',
      '....8..79',
    ];

    return GameSessionController(
      difficulty: difficulty,
      initialState: GameState.initial(
        board: _boardFromRows(puzzleRows, useGivens: true),
        solution: _boardFromRows(solutionRows, useGivens: true),
        puzzleId: 'demo-${difficulty.name}',
        difficulty: difficulty,
        maxMistakes: 3,
      ),
    );
  }

  final GameDifficulty difficulty;
  final SudokuGameEngine _engine;
  final bool restrictInvalidNotes;
  final bool startTimer;

  GameState _state;
  Timer? _timer;
  int? _selectedInputDigit;

  GameState get state => _state;

  SudokuBoard get board => _state.board;

  BoardPosition? get selectedCell => _state.selectedCell;

  bool get noteModeEnabled => _state.noteModeEnabled;

  int get mistakesUsed => _state.mistakesUsed;

  int get maxMistakes => _state.maxMistakes;

  bool get canUndo => _state.undoStack.isNotEmpty;

  bool get isComplete => _state.isComplete;

  bool get isGameOver => _state.isGameOver;

  int? get selectedInputDigit => _selectedInputDigit;

  String get elapsedLabel => _formatDuration(_state.elapsedTime);

  String get mistakeLabel => '$mistakesUsed / $maxMistakes';

  String get difficultyLabel => difficulty.label;

  String? get statusLabel {
    if (_state.isComplete) {
      return 'Puzzle solved';
    }

    if (_state.isGameOver) {
      return 'Mistake limit reached';
    }

    return null;
  }

  int? solutionValueAt(int row, int col) {
    return _state.solution?.cellAt(row, col).value;
  }

  bool isDigitSelected(int digit) => _selectedInputDigit == digit;

  int officialPlacementCount(int digit) {
    _validateDigit(digit);
    return board.cells.where((cell) => cell.value == digit).length;
  }

  int remainingPlacementCount(int digit) {
    final remaining = 9 - officialPlacementCount(digit);
    return remaining < 0 ? 0 : remaining;
  }

  bool isDigitAvailable(int digit) => remainingPlacementCount(digit) > 0;

  bool highlightsPlacedDigit(SudokuCell cell) {
    return _selectedInputDigit != null && cell.value == _selectedInputDigit;
  }

  bool highlightsMatchingNote(SudokuCell cell) {
    return _selectedInputDigit != null &&
        cell.value == null &&
        cell.notes.contains(_selectedInputDigit);
  }

  void handleCellTap(BoardPosition position) {
    final selectedState = _engine.selectCell(_state, position);
    final selectedDigit = _selectedInputDigit;

    if (selectedDigit == null || selectedState.isGameOver || selectedState.isComplete) {
      _updateState(selectedState);
      return;
    }

    if (selectedState.noteModeEnabled &&
        restrictInvalidNotes &&
        _shouldBlockNoteDigit(
          selectedState,
          position,
          selectedDigit,
        )) {
      _updateState(selectedState);
      return;
    }

    _updateState(
      _engine.applyDigit(
        selectedState,
        selectedDigit,
        position: position,
      ),
    );
  }

  void selectCell(BoardPosition position) {
    _updateState(_engine.selectCell(_state, position));
  }

  void inputDigit(int digit) {
    _validateDigit(digit);

    final previousSelectedDigit = _selectedInputDigit;
    _selectedInputDigit = digit;

    if (_state.noteModeEnabled &&
        restrictInvalidNotes &&
        _shouldBlockNoteDigit(
          _state,
          _state.selectedCell,
          digit,
        )) {
      if (previousSelectedDigit != _selectedInputDigit) {
        notifyListeners();
      }
      return;
    }

    _updateState(
      _engine.applyDigit(_state, digit),
      forceNotify: previousSelectedDigit != _selectedInputDigit,
    );
  }

  void toggleNoteMode() {
    _updateState(_engine.toggleNoteMode(_state));
  }

  void erase() {
    _updateState(_engine.erase(_state));
  }

  void undo() {
    _updateState(_engine.undo(_state));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_state.isGameOver || _state.isComplete) {
        _timer?.cancel();
        return;
      }

      _state = _state.copyWith(
        elapsedTime: _state.elapsedTime + const Duration(seconds: 1),
      );
      notifyListeners();
    });
  }

  void _updateState(GameState nextState, {bool forceNotify = false}) {
    if (nextState == _state) {
      if (forceNotify) {
        notifyListeners();
      }
      return;
    }

    _state = nextState;
    _clearCompletedDigitSelectionIfNeeded();
    if (_state.isGameOver || _state.isComplete) {
      _timer?.cancel();
    }
    notifyListeners();
  }

  bool _shouldBlockNoteDigit(
    GameState state,
    BoardPosition? position,
    int digit,
  ) {
    if (position == null) {
      return false;
    }

    final cell = state.board.cellAt(position.row, position.col);
    if (cell.isGiven || cell.userValue != null) {
      return false;
    }

    if (cell.notes.contains(digit)) {
      return false;
    }

    return !_isNoteAllowed(state.board, position, digit);
  }

  bool _isNoteAllowed(
    SudokuBoard board,
    BoardPosition position,
    int digit,
  ) {
    for (var index = 0; index < 9; index += 1) {
      if (index != position.col &&
          board.cellAt(position.row, index).value == digit) {
        return false;
      }

      if (index != position.row &&
          board.cellAt(index, position.col).value == digit) {
        return false;
      }
    }

    final rowStart = (position.row ~/ 3) * 3;
    final colStart = (position.col ~/ 3) * 3;
    for (var row = rowStart; row < rowStart + 3; row += 1) {
      for (var col = colStart; col < colStart + 3; col += 1) {
        if (row == position.row && col == position.col) {
          continue;
        }

        if (board.cellAt(row, col).value == digit) {
          return false;
        }
      }
    }

    return true;
  }

  void _clearCompletedDigitSelectionIfNeeded() {
    final selectedDigit = _selectedInputDigit;
    if (selectedDigit == null) {
      return;
    }

    if (!isDigitAvailable(selectedDigit)) {
      _selectedInputDigit = null;
    }
  }
}

SudokuBoard _boardFromRows(List<String> rows, {required bool useGivens}) {
  return SudokuBoard(
    cells: [
      for (var row = 0; row < rows.length; row += 1)
        for (var col = 0; col < rows[row].length; col += 1)
          _cellFromChar(
            row: row,
            col: col,
            char: rows[row][col],
            useGivens: useGivens,
          ),
    ],
  );
}

SudokuCell _cellFromChar({
  required int row,
  required int col,
  required String char,
  required bool useGivens,
}) {
  if (char == '.') {
    return SudokuCell(row: row, col: col);
  }

  final value = int.parse(char);
  return useGivens
      ? SudokuCell(row: row, col: col, givenValue: value)
      : SudokuCell(row: row, col: col, userValue: value);
}

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

void _validateDigit(int digit) {
  if (digit < 1 || digit > 9) {
    throw ArgumentError.value(digit, 'digit', 'Must be between 1 and 9.');
  }
}
