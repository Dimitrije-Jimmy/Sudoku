import 'package:flutter/material.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';
import 'package:sudoku/features/game/presentation/widgets/game_controls.dart';
import 'package:sudoku/features/game/presentation/widgets/sudoku_board_view.dart';

class GamePage extends StatelessWidget {
  const GamePage({
    super.key,
    required this.controller,
  });

  final GameSessionController? controller;

  @override
  Widget build(BuildContext context) {
    final gameController = controller;
    if (gameController == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Game'),
        ),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'No game session is active. Start a game from the home screen.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation: gameController,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('${gameController.difficultyLabel} Game'),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 760;

                if (isWide) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 560),
                              child: SudokuBoardView(controller: gameController),
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        SizedBox(
                          width: 320,
                          child: SingleChildScrollView(
                            child: _GameSidePanel(controller: gameController),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _GameTopPanel(controller: gameController),
                      const SizedBox(height: 12),
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 520),
                            child: SudokuBoardView(controller: gameController),
                          ),
                        ),
                      ),
                      if (gameController.statusLabel != null) ...[
                        const SizedBox(height: 12),
                        _StatusBanner(message: gameController.statusLabel!),
                      ],
                      const SizedBox(height: 12),
                      GameControls(controller: gameController),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _GameTopPanel extends StatelessWidget {
  const _GameTopPanel({required this.controller});

  final GameSessionController controller;

  @override
  Widget build(BuildContext context) {
    final selectionLabel = controller.selectedCell == null
        ? (controller.selectedInputDigit == null
            ? 'Select a cell or a number to start.'
            : 'Selected number: ${controller.selectedInputDigit}')
        : 'Selected cell: r${controller.selectedCell!.row + 1} c${controller.selectedCell!.col + 1}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _InfoCard(
              title: 'Time',
              value: controller.elapsedLabel,
              valueKey: const ValueKey('timer-display'),
            ),
            _InfoCard(
              title: 'Mistakes',
              value: controller.mistakeLabel,
              valueKey: const ValueKey('mistake-display'),
            ),
            _InfoCard(
              title: 'Mode',
              value: controller.noteModeEnabled ? 'Pencil' : 'Value',
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          selectionLabel,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class _GameSidePanel extends StatelessWidget {
  const _GameSidePanel({required this.controller});

  final GameSessionController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _GameTopPanel(controller: controller),
        if (controller.statusLabel != null) ...[
          const SizedBox(height: 16),
          _StatusBanner(message: controller.statusLabel!),
        ],
        const SizedBox(height: 16),
        GameControls(controller: controller),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.value,
    this.valueKey,
  });

  final String title;
  final String value;
  final Key? valueKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minWidth: 100),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge,
          ),
          const SizedBox(height: 6),
          Text(
            value,
            key: valueKey,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
