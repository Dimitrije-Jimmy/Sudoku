import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/move.dart';
import 'package:sudoku/domain/sudoku_cell.dart';

void main() {
  test('stores matching before and after cell snapshots', () {
    final move = Move(
      type: MoveType.placeValue,
      position: BoardPosition(row: 1, col: 3),
      previousCell: SudokuCell(row: 1, col: 3),
      nextCell: SudokuCell(row: 1, col: 3, userValue: 9),
    );

    expect(move.type, MoveType.placeValue);
    expect(move.nextCell.userValue, 9);
  });

  test('rejects mismatched move coordinates', () {
    expect(
      () => Move(
        type: MoveType.erase,
        position: BoardPosition(row: 2, col: 2),
        previousCell: SudokuCell(row: 2, col: 2, userValue: 3),
        nextCell: SudokuCell(row: 2, col: 1),
      ),
      throwsArgumentError,
    );
  });
}
