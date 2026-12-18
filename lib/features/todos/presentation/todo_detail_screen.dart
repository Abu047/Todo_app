import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../domain/models.dart';
import 'todo_actions.dart';
import 'todos_providers.dart';

/// Shows an existing to-do (`/todo/:id`) or a blank form (`/todo/new`).
class TodoDetailScreen extends ConsumerStatefulWidget {
  const TodoDetailScreen({super.key, this.id});

  /// null means "create a new to-do".
  final String? id;

  @override
  ConsumerState<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends ConsumerState<TodoDetailScreen> {
  late final Todo? _todo;
  late final TextEditingController _title;
  late final TextEditingController _note;
  DateTime? _dueDate;

  bool get _isNew => widget.id == null;

  @override
  void initState() {
    super.initState();
    _todo = _isNew
        ? null
        : ref.read(todosProvider).where((t) => t.id == widget.id).firstOrNull;
    _title = TextEditingController(text: _todo?.title);
    _note = TextEditingController(text: _todo?.note);
    _dueDate = _todo?.dueDate;
    // Rebuild on every keystroke so Save can enable or disable.
    _title.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/'); // opened directly by URL: nothing to go back to
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  void _save() {
    final notifier = ref.read(todosProvider.notifier);
    final title = _title.text.trim();
    final note = _note.text.trim();
    if (_isNew) {
      notifier.add(title, note: note, dueDate: _dueDate);
    } else {
      notifier.update(widget.id!, title, note, _dueDate);
    }
    _close();
  }

  void _delete() {
    deleteWithUndo(context, ref, _todo!);
    _close();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isNew && _todo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('To-Do')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    final canSave = _title.text.trim().isNotEmpty;
    final due = _dueDate;

    return Scaffold(
      appBar: AppBar(title: Text(_isNew ? 'New To-Do' : 'Edit To-Do')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.m),
        children: [
          TextField(
            controller: _title,
            autofocus: _isNew,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Title *',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          TextField(
            controller: _note,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today_outlined),
                  label: Text(
                    due == null
                        ? 'Add due date (optional)'
                        : 'Due ${MaterialLocalizations.of(context).formatMediumDate(due)}',
                  ),
                ),
              ),
              if (due != null)
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: 'Remove due date',
                  onPressed: () => setState(() => _dueDate = null),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          FilledButton(
            onPressed: canSave ? _save : null,
            child: const Text('Save'),
          ),
          if (!_isNew) ...[
            const SizedBox(height: AppSpacing.s),
            OutlinedButton.icon(
              onPressed: _delete,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
