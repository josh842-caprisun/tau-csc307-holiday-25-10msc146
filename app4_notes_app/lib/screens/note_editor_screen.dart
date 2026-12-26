import 'package:flutter/material.dart';
import '../models/study_note.dart';
import '../theme/nordic_theme.dart';

class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({super.key, this.note});

  final StudyNote? note;

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController =
      TextEditingController(text: widget.note?.title ?? '');
  late final TextEditingController _bodyController =
      TextEditingController(text: widget.note?.body ?? '');
  late bool _isPinned = widget.note?.isPinned ?? false;
  late bool _isDone = widget.note?.isDone ?? false;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final now = DateTime.now();
    final updated = widget.note != null
        ? widget.note!.copyWith(
            title: _titleController.text.trim(),
            body: _bodyController.text.trim(),
            updatedAt: now,
            isPinned: _isPinned,
            isDone: _isDone,
          )
        : StudyNote(
            id: now.microsecondsSinceEpoch.toString(),
            title: _titleController.text.trim(),
            body: _bodyController.text.trim(),
            updatedAt: now,
            isPinned: _isPinned,
            isDone: _isDone,
          );

    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? 'Edit Note' : 'New Note',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              key: const Key('note-save-button'),
              onPressed: _save,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      key: const Key('note-title-field'),
                      controller: _titleController,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        hintText: 'Enter note or task title',
                      ),
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? 'Title is required.'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const Key('note-body-field'),
                      controller: _bodyController,
                      minLines: 5,
                      maxLines: 9,
                      decoration: const InputDecoration(
                        labelText: 'Content',
                        hintText: 'Write your notes or checklist details...',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      child: Column(
                        children: [
                          SwitchListTile(
                            title: const Text(
                              'Pin to shelf',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: const Text(
                              'Highlight in the top Pinned shelf',
                              style: TextStyle(
                                fontSize: 12,
                                color: NordicColors.muted,
                              ),
                            ),
                            value: _isPinned,
                            onChanged: (v) => setState(() => _isPinned = v),
                          ),
                          const Divider(height: 1, color: NordicColors.border),
                          SwitchListTile(
                            title: const Text(
                              'Completed',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: const Text(
                              'Mark this task as done',
                              style: TextStyle(
                                fontSize: 12,
                                color: NordicColors.muted,
                              ),
                            ),
                            value: _isDone,
                            onChanged: (v) => setState(() => _isDone = v),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
