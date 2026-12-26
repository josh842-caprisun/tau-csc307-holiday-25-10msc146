import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app3_expense_tracker/main.dart';

void main() {
  testWidgets('computes balance, filters, adds entry, and undoes swipe delete', (
    tester,
  ) async {
    await tester.pumpWidget(const SpendFlowApp());

    // Initial income 67,000 - expenses 21,100 = NGN 45,900
    expect(find.text('NGN 45,900'), findsOneWidget);
    expect(find.text('Groceries & Fruit Pack'), findsOneWidget);

    // Filter to Income only
    await tester.tap(find.text('Income').last);
    await tester.pumpAndSettle();
    expect(find.text('Monthly Stipend'), findsOneWidget);
    expect(find.text('Groceries & Fruit Pack'), findsNothing);

    // Switch back to All
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();

    // Add new expense via pushed AddExpenseScreen
    await tester.tap(find.byKey(const Key('add-transaction-fab')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('tx-title-field')),
      'Study Cafe Coffee',
    );
    await tester.enterText(find.byKey(const Key('tx-amount-field')), '1900');
    await tester.tap(find.byKey(const Key('tx-save-button')));
    await tester.pumpAndSettle();

    expect(find.text('Study Cafe Coffee'), findsOneWidget);
    expect(find.text('NGN 44,000'), findsOneWidget);

    // Swipe-to-delete and press UNDO
    await tester.drag(find.text('Study Cafe Coffee'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Study Cafe Coffee'), findsNothing);

    await tester.tap(find.text('UNDO'));
    await tester.pumpAndSettle();
    expect(find.text('Study Cafe Coffee'), findsOneWidget);
  });
}
