import 'package:flutter/material.dart';
import 'package:sudoku/app/app_state.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/features/home/presentation/widgets/current_game_card.dart';
import 'package:sudoku/features/home/presentation/widgets/difficulty_picker_sheet.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.appState,
    required this.onStartGame,
    required this.onContinueGame,
  });

  final AppStateController appState;
  final ValueChanged<GameDifficulty> onStartGame;
  final VoidCallback onContinueGame;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, child) {
        final currentGame = appState.currentGameSession;
        return Scaffold(
          body: ListView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            children: [
              Text(
                'Sudoku',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF204B88),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                appState.hasInProgressGame
                    ? 'Pick up your current puzzle or start a fresh board.'
                    : 'Start a new puzzle and jump straight into the grid.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 28),
              if (appState.hasInProgressGame && currentGame != null) ...[
                CurrentGameCard(
                  difficultyLabel: currentGame.difficultyLabel,
                  elapsedLabel: currentGame.elapsedLabel,
                  mistakeLabel: currentGame.mistakeLabel,
                  onContinue: onContinueGame,
                ),
                const SizedBox(height: 18),
              ],
              FilledButton.tonal(
                key: const ValueKey('start-new-game-button'),
                onPressed: () => _showDifficultyPicker(context),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Text(
                  appState.hasInProgressGame ? 'Start New Game' : 'Start New Game',
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Quick start',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'A new puzzle always opens with the in-memory demo board for the selected difficulty until asset loading is added.',
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showDifficultyPicker(BuildContext context) async {
    final difficulty = await showModalBottomSheet<GameDifficulty>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      builder: (context) => const DifficultyPickerSheet(),
    );

    if (difficulty != null) {
      onStartGame(difficulty);
    }
  }
}
