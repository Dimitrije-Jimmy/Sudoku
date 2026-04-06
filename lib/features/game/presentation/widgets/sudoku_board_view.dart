import 'package:flutter/material.dart';
import 'package:sudoku/domain/board_position.dart';
import 'package:sudoku/domain/sudoku_cell.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';

class SudokuBoardView extends StatelessWidget {
  const SudokuBoardView({
    super.key,
    required this.controller,
  });

  final GameSessionController controller;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              for (var row = 0; row < 9; row += 1)
                Expanded(
                  child: Row(
                    children: [
                      for (var col = 0; col < 9; col += 1)
                        Expanded(
                          child: _SudokuBoardCell(
                            controller: controller,
                            position: BoardPosition(row: row, col: col),
                            cell: controller.board.cellAt(row, col),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SudokuBoardCell extends StatelessWidget {
  const _SudokuBoardCell({
    required this.controller,
    required this.position,
    required this.cell,
  });

  final GameSessionController controller;
  final BoardPosition position;
  final SudokuCell cell;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = controller.selectedCell == position;
    final highlightsPlacedDigit = controller.highlightsPlacedDigit(cell);
    final highlightsNote = controller.highlightsMatchingNote(cell);
    final solutionValue = controller.solutionValueAt(position.row, position.col);
    final isWrong =
        cell.userValue != null &&
        solutionValue != null &&
        cell.userValue != solutionValue;

    return Padding(
      padding: const EdgeInsets.all(1),
      child: Material(
        color: _backgroundColor(
          theme: theme,
          isSelected: isSelected,
          isGiven: cell.isGiven,
          isWrong: isWrong,
          highlightsPlacedDigit: highlightsPlacedDigit,
          highlightsNote: highlightsNote,
        ),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          key: ValueKey('board-cell-${position.row}-${position.col}'),
          borderRadius: BorderRadius.circular(8),
          onTap: () => controller.handleCellTap(position),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border(
                top: BorderSide(
                  color: theme.colorScheme.outlineVariant,
                  width: position.row % 3 == 0 ? 2 : 0.5,
                ),
                left: BorderSide(
                  color: theme.colorScheme.outlineVariant,
                  width: position.col % 3 == 0 ? 2 : 0.5,
                ),
                right: BorderSide(
                  color: theme.colorScheme.outlineVariant,
                  width: position.col == 8 ? 2 : 0.5,
                ),
                bottom: BorderSide(
                  color: theme.colorScheme.outlineVariant,
                  width: position.row == 8 ? 2 : 0.5,
                ),
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: theme.colorScheme.primary.withValues(alpha: 0.28),
                        blurRadius: 0,
                        spreadRadius: 1.4,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: _CellContents(
                  cell: cell,
                  highlightedDigit: controller.selectedInputDigit,
                  highlightsPlacedDigit: highlightsPlacedDigit,
                  highlightsNote: highlightsNote,
                  isWrong: isWrong,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor({
    required ThemeData theme,
    required bool isSelected,
    required bool isGiven,
    required bool isWrong,
    required bool highlightsPlacedDigit,
    required bool highlightsNote,
  }) {
    Color base = isGiven
        ? theme.colorScheme.surfaceContainerHigh
        : theme.colorScheme.surface;

    if (highlightsPlacedDigit) {
      base = Color.alphaBlend(
        theme.colorScheme.primary.withValues(alpha: 0.18),
        base,
      );
    } else if (highlightsNote) {
      base = Color.alphaBlend(
        theme.colorScheme.primary.withValues(alpha: 0.10),
        base,
      );
    }

    if (isWrong) {
      base = const Color(0xFFFFE5E1);
    }

    if (isSelected) {
      base = Color.alphaBlend(
        theme.colorScheme.primary.withValues(alpha: 0.22),
        base,
      );
    }

    return base;
  }
}

class _CellContents extends StatelessWidget {
  const _CellContents({
    required this.cell,
    required this.highlightedDigit,
    required this.highlightsPlacedDigit,
    required this.highlightsNote,
    required this.isWrong,
  });

  final SudokuCell cell;
  final int? highlightedDigit;
  final bool highlightsPlacedDigit;
  final bool highlightsNote;
  final bool isWrong;

  @override
  Widget build(BuildContext context) {
    if (cell.value != null) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${cell.value}',
          style: TextStyle(
            fontSize: 26,
            fontWeight: cell.isGiven ? FontWeight.w700 : FontWeight.w600,
            color: isWrong
                ? const Color(0xFFC03A2B)
                : highlightsPlacedDigit
                ? const Color(0xFF1D4F91)
                : cell.isGiven
                ? const Color(0xFF233243)
                : const Color(0xFF305C95),
          ),
        ),
      );
    }

    if (cell.notes.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var start = 1; start <= 9; start += 3)
          Expanded(
            child: Row(
              children: [
                for (var note = start; note < start + 3; note += 1)
                  Expanded(
                    child: Center(
                      child: Text(
                        cell.notes.contains(note) ? '$note' : '',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: note == highlightedDigit
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: note == highlightedDigit && highlightsNote
                              ? const Color(0xFF1D4F91)
                              : const Color(0xFF57626C),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
