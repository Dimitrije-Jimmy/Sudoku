import 'package:flutter/material.dart';
import 'package:sudoku/app/app_state.dart';
import 'package:sudoku/core/game_difficulty.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.appState,
    required this.onStartGame,
  });

  final AppStateController appState;
  final ValueChanged<GameDifficulty> onStartGame;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Sudoku'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Select a difficulty',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                appState.selectedDifficulty == null
                    ? 'No game selected yet.'
                    : 'Latest selection: ${appState.selectedDifficultyLabel}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              const Text(
                'Choose any difficulty to open the placeholder game screen.',
              ),
              const SizedBox(height: 24),
              for (final difficulty in GameDifficulty.values) ...[
                ElevatedButton(
                  onPressed: () => onStartGame(difficulty),
                  child: Text('Start ${difficulty.label} Game'),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        );
      },
    );
  }
}
