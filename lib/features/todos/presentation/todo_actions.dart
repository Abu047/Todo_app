import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';
import 'todos_providers.dart';

typedef TodoInput = ({String title, String description});

/// Opens the dialog to add a to-do, or to edit one when [todo] is given.
Future<void> showTodoDialog(
  BuildContext context,
  WidgetRef ref, {
  Todo? todo,
}) async {
  final notifier = ref.read(todosProvider.notifier);
  final input = await showDialog<TodoInput>(
    context: context,
    builder: (_) => _TodoDialog(todo: todo),
  );
  if (input == null) return; // Cancel

  if (todo == null) {
    notifier.add(input.title, input.description);
  } else {
    notifier.edit(todo.id, input.title, input.description);
  }
}

/// Deletes a to-do and shows a message with an Undo button.
void deleteWithUndo(BuildContext context, WidgetRef ref, Todo todo) {
  final notifier = ref.read(todosProvider.notifier);
  final index = ref.read(todosProvider).indexWhere((t) => t.id == todo.id);
  final messenger = ScaffoldMessenger.of(context);

  notifier.remove(todo.id);

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('Deleted "${todo.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => notifier.restore(todo, index),
        ),
      ),
    );
}

class _TodoDialog extends StatefulWidget {
  const _TodoDialog({this.todo});

  final Todo? todo;

  @override
  State<_TodoDialog> createState() => _TodoDialogState();
}

class _TodoDialogState extends State<_TodoDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.todo?.title);
  late final _description =
      TextEditingController(text: widget.todo?.description);

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop((
      title: _title.text.trim(),
      description: _description.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.todo == null;

    return AlertDialog(
      title: Text(isNew ? 'New To-Do' : 'Edit To-Do'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Title *',
                  hintText: 'What needs to be done?',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter a title'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _description,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(isNew ? 'Add' : 'Save'),
        ),
      ],
    );
  }
}
