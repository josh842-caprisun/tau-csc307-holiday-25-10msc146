import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app1_profile_card/main.dart';

void main() {
  testWidgets('renders Joshua profile details and toggles dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusProfileApp());

    expect(find.text('Adewumi Joshua Oluwaferanmi'), findsOneWidget);
    expect(find.text('25/10MSC146'), findsOneWidget);
    expect(find.text('Computer Science'), findsOneWidget);
    expect(find.text('joshua.adewumi@tau.edu.ng'), findsOneWidget);

    final switchFinder = find.byKey(const Key('theme-toggle-switch'));
    expect(tester.widget<Switch>(switchFinder).value, isFalse);

    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(switchFinder).value, isTrue);
  });
}
