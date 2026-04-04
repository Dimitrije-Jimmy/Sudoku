import 'package:flutter/material.dart';
import 'package:sudoku/app/app_state.dart';

class GamePage extends StatelessWidget {
  const GamePage({
    super.key,
    required this.appState,
  });

  final AppStateController appState;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Game'),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Game page',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    appState.selectedDifficulty == null
                        ? 'No difficulty selected.'
                        : 'Selected difficulty: ${appState.selectedDifficultyLabel}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Sudoku board UI will be added in a later task.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
