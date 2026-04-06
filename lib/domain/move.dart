import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/sudoku_cell.dart';

enum MoveType {
  placeValue,
  toggleNote,
  erase,
}

class Move {
  Move({
    required this.type,
    required this.position,
    required this.previousCell,
    required this.nextCell,
    this.mistakeDelta = 0,
  }) {
    final matchesPrevious = previousCell.row == position.row &&
        previousCell.col == position.col;
    final matchesNext =
        nextCell.row == position.row && nextCell.col == position.col;

    if (!matchesPrevious || !matchesNext) {
      throw ArgumentError(
        'Move position must match the previous and next cell coordinates.',
      );
    }

    if (mistakeDelta < 0) {
      throw ArgumentError.value(
        mistakeDelta,
        'mistakeDelta',
        'Must be zero or greater.',
      );
    }
  }

  final MoveType type;
  final BoardPosition position;
  final SudokuCell previousCell;
  final SudokuCell nextCell;
  final int mistakeDelta;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is Move &&
        other.type == type &&
        other.position == position &&
        other.previousCell == previousCell &&
        other.nextCell == nextCell &&
        other.mistakeDelta == mistakeDelta;
  }

  @override
  int get hashCode {
    return Object.hash(type, position, previousCell, nextCell, mistakeDelta);
  }
}
