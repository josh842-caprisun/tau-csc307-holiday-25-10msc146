import 'package:flutter/material.dart';
import '../models/study_note.dart';
import '../services/note_repository.dart';
import '../theme/nordic_theme.dart';
import 'note_editor_screen.dart';

enum NotesFilter { all, pinned, active, done }

class NotesHomeScreen extends StatefulWidget {
  const NotesHomeScreen({super.key, this.repository});

  final NoteRepository? repository;

  @override
  State<NotesHomeScreen> createState() => _NotesHomeScreenState();
}

class _NotesHomeScreenState extends State<NotesHomeScreen> {
  late final NoteRepository _repo = widget.repository ?? NoteRepository();
  final TextEditingController _searchController = TextEditingController();

  List<StudyNote> _notes = [];
  bool _loading = true;
  String _query = '';
  NotesFilter _filter = NotesFilter.all;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    final loaded = await _repo.loadAll();
    if (!mounted) return;
    setState(() {
      _notes = _ordered(loaded);
      _loading = false;
    });
  }

  List<StudyNote> _ordered(List<StudyNote> list) {
    final copy = List<StudyNote>.from(list);
    copy.sort((a, b) {
      if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return copy;
  }

  Future<void> _saveNotes(List<StudyNote> next) async {
    final sorted = _ordered(next);
    setState(() => _notes = sorted);
    await _repo.saveAll(sorted);
  }

  List<StudyNote> get _pinnedShelf =>
      _notes.where((n) => n.isPinned).toList();

  List<StudyNote> get _filteredNotes {
    final q = _query.trim().toLowerCase();
    return _notes.where((n) {
      if (_filter == NotesFilter.pinned && !n.isPinned) return false;
      if (_filter == NotesFilter.active && n.isDone) return false;
      if (_filter == NotesFilter.done && !n.isDone) return false;
      if (q.isNotEmpty) {
        if (!n.title.toLowerCase().contains(q) &&
            !n.body.toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  Future<void> _openEditor([StudyNote? existing]) async {
    final result = await Navigator.of(context).push<StudyNote>(
      MaterialPageRoute(builder: (_) => NoteEditorScreen(note: existing)),
    );
    if (result == null) return;

    final next = List<StudyNote>.from(_notes);
    final idx = next.indexWhere((n) => n.id == result.id);
    if (idx >= 0) {
      next[idx] = result;
    } else {
      next.insert(0, result);
    }
    await _saveNotes(next);
  }

  Future<void> _toggleDone(StudyNote note) async {
    await _saveNotes(
      _notes
          .map(
            (n) => n.id == note.id
                ? n.copyWith(isDone: !n.isDone, updatedAt: DateTime.now())
                : n,
          )
          .toList(),
    );
  }

  Future<void> _togglePin(StudyNote note) async {
    await _saveNotes(
      _notes
          .map((n) => n.id == note.id ? n.copyWith(isPinned: !n.isPinned) : n)
          .toList(),
    );
  }

  Future<void> _delete(StudyNote note) async {
    await _saveNotes(_notes.where((n) => n.id != note.id).toList());
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed "${note.title}"'),
          action: SnackBarAction(
            label: 'UNDO',
            textColor: NordicColors.mintBright,
            onPressed: () => _saveNotes([note, ..._notes]),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final showPinnedShelf =
        _filter == NotesFilter.all && _query.trim().isEmpty && _pinnedShelf.isNotEmpty;
    final listItems = showPinnedShelf
        ? _filteredNotes.where((n) => !n.isPinned).toList()
        : _filteredNotes;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            const Text(
              'Vault Notes',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 19,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: NordicColors.tint,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '${_notes.length}',
                style: const TextStyle(
                  fontFamily: 'RobotoMono',
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: NordicColors.plum,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('new-note-fab'),
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        onPressed: () => _openEditor(),
        backgroundColor: NordicColors.plum,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'New Note',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Real-time search bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: TextField(
                    key: const Key('notes-search-field'),
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search notes and tasks...',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: NordicColors.muted,
                      ),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                            )
                          : null,
                    ),
                  ),
                ),

                // Filter pills
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _PillTab(
                        label: 'All',
                        selected: _filter == NotesFilter.all,
                        onTap: () => setState(() => _filter = NotesFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _PillTab(
                        label: 'Pinned',
                        selected: _filter == NotesFilter.pinned,
                        onTap: () =>
                            setState(() => _filter = NotesFilter.pinned),
                      ),
                      const SizedBox(width: 8),
                      _PillTab(
                        label: 'Active',
                        selected: _filter == NotesFilter.active,
                        onTap: () =>
                            setState(() => _filter = NotesFilter.active),
                      ),
                      const SizedBox(width: 8),
                      _PillTab(
                        label: 'Done',
                        selected: _filter == NotesFilter.done,
                        onTap: () => setState(() => _filter = NotesFilter.done),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
                          children: [
                            if (showPinnedShelf) ...[
                              const Text(
                                'Pinned',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                height: 152,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _pinnedShelf.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    final item = _pinnedShelf[index];
                                    return SizedBox(
                                      width: 210,
                                      child: Material(
                                        color: NordicColors.aubergine,
                                        borderRadius: BorderRadius.circular(18),
                                        child: InkWell(
                                          borderRadius:
                                              BorderRadius.circular(18),
                                          onTap: () => _openEditor(item),
                                          child: Padding(
                                            padding: const EdgeInsets.all(14),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'PINNED',
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'RobotoMono',
                                                        fontSize: 9.5,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: NordicColors
                                                            .mintBright,
                                                      ),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () =>
                                                          _togglePin(item),
                                                      child: const Icon(
                                                        Icons.push_pin_rounded,
                                                        size: 16,
                                                        color: NordicColors
                                                            .plumBright,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  item.title,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w700,
                                                    color: NordicColors
                                                        .aubergineText,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Expanded(
                                                  child: Text(
                                                    item.body,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 11.5,
                                                      height: 1.35,
                                                      color: Color(0xFFB7ADCE),
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  item.timestampLabel(),
                                                  style: const TextStyle(
                                                    fontFamily: 'RobotoMono',
                                                    fontSize: 10,
                                                    color: Color(0xFF9C91B8),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 18),
                            ],

                            Text(
                              showPinnedShelf ? 'All Notes & Tasks' : 'Results',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),

                            if (listItems.isEmpty)
                              const Card(
                                child: Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Text(
                                    'No notes match this filter.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: NordicColors.muted),
                                  ),
                                ),
                              )
                            else
                              for (int i = 0; i < listItems.length; i++) ...[
                                _NoteRowCard(
                                  note: listItems[i],
                                  onTap: () => _openEditor(listItems[i]),
                                  onToggleDone: () => _toggleDone(listItems[i]),
                                  onTogglePin: () => _togglePin(listItems[i]),
                                  onDelete: () => _delete(listItems[i]),
                                ),
                                if (i < listItems.length - 1)
                                  const SizedBox(height: 10),
                              ],
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NoteRowCard extends StatelessWidget {
  const _NoteRowCard({
    required this.note,
    required this.onTap,
    required this.onToggleDone,
    required this.onTogglePin,
    required this.onDelete,
  });

  final StudyNote note;
  final VoidCallback onTap;
  final VoidCallback onToggleDone;
  final VoidCallback onTogglePin;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: note.isDone,
                activeColor: NordicColors.mint,
                onChanged: (_) => onToggleDone(),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      note.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        decoration:
                            note.isDone ? TextDecoration.lineThrough : null,
                        color:
                            note.isDone ? NordicColors.muted : NordicColors.ink,
                      ),
                    ),
                    if (note.body.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        note.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: NordicColors.muted,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      note.timestampLabel(),
                      style: const TextStyle(
                        fontFamily: 'RobotoMono',
                        fontSize: 10.5,
                        color: NordicColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onTogglePin,
                    icon: Icon(
                      note.isPinned
                          ? Icons.push_pin_rounded
                          : Icons.push_pin_outlined,
                      size: 18,
                      color:
                          note.isPinned ? NordicColors.plum : NordicColors.muted,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onDelete,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: NordicColors.crimson,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillTab extends StatelessWidget {
  const _PillTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(99),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? NordicColors.aubergine : NordicColors.card,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: selected ? NordicColors.aubergine : NordicColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color:
                selected ? NordicColors.aubergineText : NordicColors.muted,
          ),
        ),
      ),
    );
  }
}
