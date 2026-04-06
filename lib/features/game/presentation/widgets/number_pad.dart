import 'package:flutter/material.dart';
import 'package:sudoku/features/game/application/game_session_controller.dart';

class NumberPad extends StatelessWidget {
  const NumberPad({
    super.key,
    required this.controller,
  });

  final GameSessionController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 6.0;
        final slotSize = (constraints.maxWidth - (spacing * 8)) / 9;
        final safeSlotSize = slotSize < 0 ? 0.0 : slotSize;

        return SizedBox(
          height: safeSlotSize,
          child: Row(
            children: [
              for (var digit = 1; digit <= 9; digit += 1) ...[
                if (digit > 1) const SizedBox(width: spacing),
                SizedBox.square(
                  dimension: safeSlotSize,
                  child: controller.isDigitAvailable(digit)
                      ? _DigitButton(
                          controller: controller,
                          digit: digit,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _DigitButton extends StatelessWidget {
  const _DigitButton({
    required this.controller,
    required this.digit,
  });

  final GameSessionController controller;
  final int digit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = controller.isDigitSelected(digit);
    final remaining = controller.remainingPlacementCount(digit);

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest.shortestSide;
        final digitFontSize = (size * 0.44).clamp(13.0, 24.0);
        final countFontSize = (size * 0.17).clamp(7.0, 11.0);
        final gap = (size * 0.04).clamp(1.0, 3.0);

        return Semantics(
          button: true,
          label: '$digit, $remaining remaining',
          child: Material(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              key: ValueKey('digit-$digit'),
              borderRadius: BorderRadius.circular(14),
              onTap: controller.isGameOver ? null : () => controller.inputDigit(digit),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '$digit',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontSize: digitFontSize,
                            fontWeight: FontWeight.w800,
                            height: 1,
                            color: isSelected
                                ? theme.colorScheme.onPrimary
                                : const Color(0xFF1E3760),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: gap),
                    Text(
                      '$remaining',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontSize: countFontSize,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: isSelected
                            ? theme.colorScheme.onPrimary.withValues(alpha: 0.82)
                            : const Color(0xFF4E5E73),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
