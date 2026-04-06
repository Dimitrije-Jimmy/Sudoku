import 'package:flutter/material.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';
import 'package:sudoku/features/game/presentation/widgets/number_pad.dart';

class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.controller,
  });

  final GameSessionController controller;

  @override
  Widget build(BuildContext context) {
    final selectedCell = controller.selectedCell;
    final canEditSelection = selectedCell != null && !controller.isGameOver;

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  key: const ValueKey('toggle-note-mode'),
                  onPressed: controller.isGameOver ? null : controller.toggleNoteMode,
                  style: FilledButton.styleFrom(
                    backgroundColor: controller.noteModeEnabled
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                  ),
                  child: Text(
                    controller.noteModeEnabled ? 'Pencil On' : 'Pencil Off',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.tonal(
                  key: const ValueKey('undo-button'),
                  onPressed: controller.canUndo ? controller.undo : null,
                  child: const Text('Undo'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.tonal(
                  key: const ValueKey('erase-button'),
                  onPressed: canEditSelection ? controller.erase : null,
                  child: const Text('Erase'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          NumberPad(controller: controller),
        ],
      ),
    );
  }
}
