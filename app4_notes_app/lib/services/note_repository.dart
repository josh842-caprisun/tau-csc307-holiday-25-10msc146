import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/study_note.dart';

class NoteRepository {
  static const String _storageKey = 'josh_csc307_notes_v1';

  Future<List<StudyNote>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);

    if (raw == null) {
      final initial = _initialNotes();
      await saveAll(initial);
      return initial;
    }

    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((item) => StudyNote.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveAll(List<StudyNote> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  List<StudyNote> _initialNotes() {
    final now = DateTime.now();
    return [
      StudyNote(
        id: 's1',
        title: 'Computer Networks Lab Prep',
        body:
            'Practice subnet masks, CIDR blocks, and TCP three-way handshake diagrams before lab resumption.',
        updatedAt: now.subtract(const Duration(hours: 1)),
        isPinned: true,
      ),
      StudyNote(
        id: 's2',
        title: 'CSC 307 Git Commit Plan',
        body:
            'Keep at least 4 clean commits per Flutter app, attach 2 mobile screenshots each, and test offline storage.',
        updatedAt: now.subtract(const Duration(hours: 5)),
        isPinned: true,
      ),
      StudyNote(
        id: 's3',
        title: 'Database Normalization Recap',
        body:
            'Review 1NF, 2NF, 3NF, and BCNF decomposition examples from lecture notes.',
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      StudyNote(
        id: 's4',
        title: 'Submit Course Registration Slip',
        body: 'Print signed departmental copy and drop it at the CS office.',
        updatedAt: now.subtract(const Duration(days: 2)),
        isDone: true,
      ),
    ];
  }
}
