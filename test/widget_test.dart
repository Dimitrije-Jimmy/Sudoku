import 'package:flutter_test/flutter_test.dart';
import 'package:sudoku/app/app.dart';

void main() {
  testWidgets('app launches home page and navigates to the game page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SudokuApp());

    expect(find.text('Select a difficulty'), findsOneWidget);
    expect(find.text('Start Medium Game'), findsOneWidget);

    await tester.tap(find.text('Start Medium Game'));
    await tester.pumpAndSettle();

    expect(find.text('Game page'), findsOneWidget);
    expect(find.text('Selected difficulty: Medium'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Select a difficulty'), findsOneWidget);
    expect(find.text('Latest selection: Medium'), findsOneWidget);
  });
}
