const Object _unsetCellValue = Object();

class SudokuCell {
  SudokuCell({
    required this.row,
    required this.col,
    this.givenValue,
    this.userValue,
    Set<int> notes = const {},
  }) : notes = Set.unmodifiable(notes) {
    _validateIndex(row, name: 'row');
    _validateIndex(col, name: 'col');
    _validateDigit(givenValue, name: 'givenValue');
    _validateDigit(userValue, name: 'userValue');

    if (givenValue != null && userValue != null) {
      throw ArgumentError(
        'A cell cannot have both a given value and a user value.',
      );
    }

    if (givenValue != null && notes.isNotEmpty) {
      throw ArgumentError('A given cell cannot contain notes.');
    }

    for (final note in notes) {
      _validateDigit(note, name: 'note');
    }
  }

  final int row;
  final int col;
  final int? givenValue;
  final int? userValue;
  final Set<int> notes;

  bool get isGiven => givenValue != null;

  int? get value => givenValue ?? userValue;

  SudokuCell copyWith({
    int? row,
    int? col,
    Object? givenValue = _unsetCellValue,
    Object? userValue = _unsetCellValue,
    Set<int>? notes,
  }) {
    return SudokuCell(
      row: row ?? this.row,
      col: col ?? this.col,
      givenValue: identical(givenValue, _unsetCellValue)
          ? this.givenValue
          : givenValue as int?,
      userValue: identical(userValue, _unsetCellValue)
          ? this.userValue
          : userValue as int?,
      notes: notes ?? this.notes,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is SudokuCell &&
        other.row == row &&
        other.col == col &&
        other.givenValue == givenValue &&
        other.userValue == userValue &&
        _setEquals(other.notes, notes);
  }

  @override
  int get hashCode {
    return Object.hash(
      row,
      col,
      givenValue,
      userValue,
      Object.hashAllUnordered(notes),
    );
  }

  @override
  String toString() {
    return 'SudokuCell(row: $row, col: $col, givenValue: $givenValue, '
        'userValue: $userValue, notes: $notes)';
  }
}

bool _setEquals(Set<int> left, Set<int> right) {
  if (left.length != right.length) {
    return false;
  }

  for (final value in left) {
    if (!right.contains(value)) {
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

void _validateDigit(int? value, {required String name}) {
  if (value == null) {
    return;
  }

  if (value < 1 || value > 9) {
    throw ArgumentError.value(value, name, 'Must be between 1 and 9.');
  }
}
