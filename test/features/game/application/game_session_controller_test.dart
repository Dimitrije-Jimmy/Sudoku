import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/game_state.dart';
import 'package:sudoku/domain/sudoku_board.dart';
import 'package:sudoku/domain/sudoku_cell.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';

void main() {
  test('selected digit highlighting applies to placed values', () {
    final controller = GameSessionController(
      difficulty: GameDifficulty.easy,
      initialState: _buildState(
        selectedCell: BoardPosition(row: 0, col: 0),
      ),
      startTimer: false,
    );

    controller.inputDigit(5);

    expect(controller.selectedInputDigit, 5);
    expect(controller.highlightsPlacedDigit(controller.board.cellAt(0, 0)), isTrue);
    expect(controller.highlightsPlacedDigit(controller.board.cellAt(1, 5)), isTrue);
    expect(controller.highlightsPlacedDigit(controller.board.cellAt(0, 1)), isFalse);
  });

  test('selected digit highlighting applies to matching notes', () {
    final controller = GameSessionController(
      difficulty: GameDifficulty.easy,
      initialState: _buildState(
        selectedCell: BoardPosition(row: 0, col: 2),
        noteModeEnabled: true,
        boardOverrides: {
          const _CellKey(4, 4): SudokuCell(row: 4, col: 4, notes: {4, 7}),
        },
      ),
      startTimer: false,
    );

    controller.inputDigit(4);

    expect(controller.selectedInputDigit, 4);
    expect(
      controller.highlightsMatchingNote(controller.board.cellAt(0, 2)),
      isTrue,
    );
    expect(
      controller.highlightsMatchingNote(controller.board.cellAt(4, 4)),
      isTrue,
    );
    expect(
      controller.highlightsMatchingNote(controller.board.cellAt(0, 1)),
      isFalse,
    );
  });

  test('remaining counts are based on official placements only', () {
    final controller = GameSessionController(
      difficulty: GameDifficulty.medium,
      initialState: _buildState(
        boardRows: const [
          '7........',
          '....7....',
          '.........',
          '.........',
          '.........',
          '.........',
          '.........',
          '.........',
          '.........',
        ],
        boardOverrides: {
          const _CellKey(2, 2): SudokuCell(row: 2, col: 2, notes: {7}),
        },
      ),
      startTimer: false,
    );

    expect(controller.officialPlacementCount(7), 2);
    expect(controller.remainingPlacementCount(7), 7);
  });

  test('completed digits are removed from number availability', () {
    final controller = GameSessionController(
      difficulty: GameDifficulty.hard,
      initialState: _buildState(
        boardRows: _solutionRows,
      ),
      startTimer: false,
    );

    expect(controller.officialPlacementCount(1), 9);
    expect(controller.remainingPlacementCount(1), 0);
    expect(controller.isDigitAvailable(1), isFalse);
  });

  test('invalid note restriction blocks impossible notes when enabled', () {
    final controller = GameSessionController(
      difficulty: GameDifficulty.expert,
      initialState: _buildState(
        selectedCell: BoardPosition(row: 0, col: 2),
        noteModeEnabled: true,
      ),
      restrictInvalidNotes: true,
      startTimer: false,
    );

    controller.inputDigit(5);

    expect(controller.selectedInputDigit, 5);
    expect(controller.board.cellAt(0, 2).notes, isEmpty);
  });
}

const _solutionRows = [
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

GameState _buildState({
  List<String> boardRows = const [
    '53..7....',
    '6..195...',
    '.98....6.',
    '8...6...3',
    '4..8.3..1',
    '7...2...6',
    '.6....28.',
    '...419..5',
    '....8..79',
  ],
  Map<_CellKey, SudokuCell> boardOverrides = const {},
  BoardPosition? selectedCell,
  bool noteModeEnabled = false,
}) {
  final board = SudokuBoard(
    cells: [
      for (var row = 0; row < 9; row += 1)
        for (var col = 0; col < 9; col += 1)
          boardOverrides[_CellKey(row, col)] ??
              _cellFromChar(
                row: row,
                col: col,
                char: boardRows[row][col],
              ),
    ],
  );

  final solution = SudokuBoard(
    cells: [
      for (var row = 0; row < 9; row += 1)
        for (var col = 0; col < 9; col += 1)
          SudokuCell(
            row: row,
            col: col,
            givenValue: int.parse(_solutionRows[row][col]),
          ),
    ],
  );

  return GameState.initial(
    board: board,
    solution: solution,
    selectedCell: selectedCell,
  ).copyWith(noteModeEnabled: noteModeEnabled);
}

SudokuCell _cellFromChar({
  required int row,
  required int col,
  required String char,
}) {
  if (char == '.') {
    return SudokuCell(row: row, col: col);
  }

  return SudokuCell(
    row: row,
    col: col,
    givenValue: int.parse(char),
  );
}

class _CellKey {
  const _CellKey(this.row, this.col);

  final int row;
  final int col;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is _CellKey && other.row == row && other.col == col;
  }

  @override
  int get hashCode => Object.hash(row, col);
}
