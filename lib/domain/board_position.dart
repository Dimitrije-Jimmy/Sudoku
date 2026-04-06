class BoardPosition {
  BoardPosition({
    required this.row,
    required this.col,
  }) {
    _validateIndex(row, name: 'row');
    _validateIndex(col, name: 'col');
  }

  final int row;
  final int col;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is BoardPosition && other.row == row && other.col == col;
  }

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'BoardPosition(row: $row, col: $col)';
}

void _validateIndex(int value, {required String name}) {
  if (value < 0 || value > 8) {
    throw ArgumentError.value(value, name, 'Must be between 0 and 8.');
  }
}
