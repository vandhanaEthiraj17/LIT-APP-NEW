import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lit/pages/luxury_store_page.dart';

void main() {
  testWidgets('LuxuryStorePage auto-test FAB navigates to Category/Product page', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: const LuxuryStorePage()));

    // Ensure the page loads
    await tester.pumpAndSettle();

    // Find the Auto Test FAB by its label
    final autoTestFinder = find.widgetWithText(FloatingActionButton, 'Auto Test');
    expect(autoTestFinder, findsOneWidget, reason: 'Auto Test FAB should be present');

    // Tap the Auto Test FAB to trigger programmatic navigation
    await tester.tap(autoTestFinder);
    await tester.pumpAndSettle();

    // After navigation, CategoryPage or ProductGridPage should be present.
    // The ProductGridPage uses AppBar title matching 'AutoTest - Clothing' (from code) or CategoryPage may show debug text.
    final debugTitleFinder = find.textContaining('AutoTest - Clothing');
    final productGridFinder = find.byType(Scaffold).at(1);

    // We expect at least one of these indicators to be present after navigation
    expect(debugTitleFinder.evaluate().isNotEmpty || productGridFinder.evaluate().isNotEmpty, true,
        reason: 'Should navigate to a product/category page');
  });
}
