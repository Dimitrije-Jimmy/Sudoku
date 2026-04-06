import 'package:flutter/material.dart';
import 'package:sudoku/core/game_difficulty.dart';

class DifficultyPickerSheet extends StatelessWidget {
  const DifficultyPickerSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Start New Game',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose a difficulty to open a fresh puzzle.',
            ),
            const SizedBox(height: 20),
            for (final difficulty in GameDifficulty.values) ...[
              FilledButton.tonal(
                key: ValueKey('start-${difficulty.name}-game-button'),
                onPressed: () => Navigator.of(context).pop(difficulty),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('Start ${difficulty.label} Game'),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
