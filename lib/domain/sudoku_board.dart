import 'package:sudoku/domain/sudoku_cell.dart';

class SudokuBoard {
  SudokuBoard({
    required List<SudokuCell> cells,
  }) : _cells = List.unmodifiable(
          [...cells]..sort(
              (left, right) =>
                  left.row == right.row
                      ? left.col.compareTo(right.col)
                      : left.row.compareTo(right.row),
            ),
        ) {
    if (_cells.length != cellCount) {
      throw ArgumentError.value(
        _cells.length,
        'cells.length',
        'A Sudoku board must contain exactly $cellCount cells.',
      );
    }

    final seenPositions = <String>{};
    for (final cell in _cells) {
      final key = '${cell.row}:${cell.col}';
      if (!seenPositions.add(key)) {
        throw ArgumentError('A Sudoku board cannot contain duplicate cells.');
      }
    }
  }

  static const int size = 9;
  static const int cellCount = size * size;

  final List<SudokuCell> _cells;

  List<SudokuCell> get cells => _cells;

  factory SudokuBoard.empty() {
    return SudokuBoard(
      cells: [
        for (var row = 0; row < size; row += 1)
          for (var col = 0; col < size; col += 1)
            SudokuCell(row: row, col: col),
      ],
    );
  }

  SudokuCell cellAt(int row, int col) {
    _validateIndex(row, name: 'row');
    _validateIndex(col, name: 'col');

    return _cells[(row * size) + col];
  }

  List<SudokuCell> rowAt(int row) {
    _validateIndex(row, name: 'row');

    final start = row * size;
    return List.unmodifiable(_cells.sublist(start, start + size));
  }

  SudokuBoard copyWithCell(SudokuCell replacement) {
    final updatedCells = _cells
        .map(
          (cell) => cell.row == replacement.row && cell.col == replacement.col
              ? replacement
              : cell,
        )
        .toList(growable: false);

    return SudokuBoard(cells: updatedCells);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is SudokuBoard && _listEquals(other._cells, _cells);
  }

  @override
  int get hashCode => Object.hashAll(_cells);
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

void _validateIndex(int value, {required String name}) {
  if (value < 0 || value > 8) {
    throw ArgumentError.value(value, name, 'Must be between 0 and 8.');
  }
}
