import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/domain/sudoku_cell.dart';

void main() {
  test('creates a given cell with a derived value', () {
    final cell = SudokuCell(
      row: 0,
      col: 1,
      givenValue: 7,
    );

    expect(cell.isGiven, isTrue);
    expect(cell.value, 7);
    expect(cell.notes, isEmpty);
  });

  test('copyWith can replace a user value and notes', () {
    final cell = SudokuCell(
      row: 3,
      col: 4,
      userValue: 5,
      notes: {1, 2},
    );

    final updatedCell = cell.copyWith(
      userValue: 9,
      notes: {3, 7},
    );

    expect(updatedCell.userValue, 9);
    expect(updatedCell.notes, {3, 7});
    expect(updatedCell.row, cell.row);
    expect(updatedCell.col, cell.col);
  });

  test('rejects a cell that has both given and user values', () {
    expect(
      () => SudokuCell(
        row: 0,
        col: 0,
        givenValue: 4,
        userValue: 8,
      ),
      throwsArgumentError,
    );
  });
}
