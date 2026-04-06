import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/domain/sudoku_board.dart';
import 'package:sudoku/domain/sudoku_cell.dart';

void main() {
  test('empty board creates 81 addressable cells', () {
    final board = SudokuBoard.empty();

    expect(board.cells, hasLength(81));
    expect(board.cellAt(0, 0), SudokuCell(row: 0, col: 0));
    expect(board.cellAt(8, 8), SudokuCell(row: 8, col: 8));
    expect(board.rowAt(4), hasLength(9));
  });

  test('copyWithCell replaces the matching position only', () {
    final board = SudokuBoard.empty();
    final updatedCell = SudokuCell(
      row: 2,
      col: 2,
      userValue: 6,
    );

    final updatedBoard = board.copyWithCell(updatedCell);

    expect(updatedBoard.cellAt(2, 2), updatedCell);
    expect(updatedBoard.cellAt(0, 0), board.cellAt(0, 0));
  });

  test('rejects a board with an invalid cell count', () {
    expect(
      () => SudokuBoard(
        cells: List.generate(
          80,
          (index) => SudokuCell(
            row: index ~/ 9,
            col: index % 9,
          ),
        ),
      ),
      throwsArgumentError,
    );
  });
}
