import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app4_notes_app/main.dart';
import 'package:app4_notes_app/services/note_repository.dart';

void main() {
  testWidgets('loads seeded notes, creates new note, persists, and searches', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const VaultNotesApp());
    await tester.pumpAndSettle();

    expect(find.text('Computer Networks Lab Prep'), findsOneWidget);

    await tester.tap(find.byKey(const Key('new-note-fab')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('note-title-field')),
      'Graph Algorithms Notes',
    );
    await tester.enterText(
      find.byKey(const Key('note-body-field')),
      'Dijkstra shortest path with min-heap priority queue.',
    );
    await tester.tap(find.byKey(const Key('note-save-button')));
    await tester.pumpAndSettle();

    expect(find.text('Graph Algorithms Notes'), findsOneWidget);

    final reloaded = await NoteRepository().loadAll();
    expect(reloaded.any((n) => n.title == 'Graph Algorithms Notes'), isTrue);

    await tester.enterText(
      find.byKey(const Key('notes-search-field')),
      'Graph',
    );
    await tester.pumpAndSettle();
    expect(find.text('Graph Algorithms Notes'), findsOneWidget);
    expect(find.text('Database Normalization Recap'), findsNothing);
  });
}
