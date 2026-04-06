import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/app/app.dart';

void main() {
  testWidgets('home screen switches from start-new only to continue flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SudokuApp());

    expect(find.byKey(const ValueKey('start-new-game-button')), findsOneWidget);
    expect(find.byKey(const ValueKey('continue-game-button')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('start-new-game-button')));
    await tester.pumpAndSettle();

    expect(find.text('Start New Game'), findsNWidgets(2));
    expect(find.text('Start Medium Game'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('start-medium-game-button')));
    await tester.pumpAndSettle();

    expect(find.text('Medium Game'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('continue-game-button')), findsOneWidget);
    expect(find.byKey(const ValueKey('start-new-game-button')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('continue-game-button')));
    await tester.pumpAndSettle();

    expect(find.text('Medium Game'), findsOneWidget);
  });

  testWidgets('game controls stay phone-friendly and interactive', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const SudokuApp());

    await tester.tap(find.byKey(const ValueKey('start-new-game-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('start-medium-game-button')));
    await tester.pumpAndSettle();

    final digitOneFinder = find.byKey(const ValueKey('digit-1'));
    final digitNineFinder = find.byKey(const ValueKey('digit-9'));
    final digitOneSize = tester.getSize(digitOneFinder);
    final digitOneCenter = tester.getCenter(digitOneFinder);
    final digitNineCenter = tester.getCenter(digitNineFinder);

    expect((digitOneSize.width - digitOneSize.height).abs(), lessThan(0.01));
    expect((digitOneCenter.dy - digitNineCenter.dy).abs(), lessThan(0.01));
    expect(digitOneCenter.dy, greaterThan(680));

    await tester.tap(find.byKey(const ValueKey('digit-4')));
    await tester.pump();

    expect(find.text('Selected number: 4'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('board-cell-0-2')));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('board-cell-0-2')),
        matching: find.text('4'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('erase-button')));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('board-cell-0-2')),
        matching: find.text('4'),
      ),
      findsNothing,
    );

    await tester.tap(find.byKey(const ValueKey('undo-button')));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('board-cell-0-2')),
        matching: find.text('4'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('toggle-note-mode')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('board-cell-0-3')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('digit-6')));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('board-cell-0-3')),
        matching: find.text('6'),
      ),
      findsOneWidget,
    );
  });
}
