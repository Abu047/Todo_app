import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import 'todo_actions.dart';
import 'todos_providers.dart';

class TodoDetailScreen extends ConsumerWidget {
  const TodoDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(todosProvider).where((t) => t.id == id).firstOrNull;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    if (todo == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('To-do not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit',
            onPressed: () => showTodoDialog(context, ref, todo: todo),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: () {
              context.pop();
              deleteWithUndo(context, ref, todo);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.m),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              avatar: Icon(
                todo.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              ),
              label: Text(todo.isDone ? 'Completed' : 'Pending'),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(todo.title, style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.l),
          Text('Description', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.s),
          Container(
            padding: const EdgeInsets.all(AppSpacing.m),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppSpacing.m),
            ),
            child: Text(
              todo.description.isEmpty ? 'No description.' : todo.description,
              style: textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          FilledButton.icon(
            onPressed: () => ref.read(todosProvider.notifier).toggle(todo.id),
            icon: Icon(
              todo.isDone ? Icons.undo : Icons.check_circle_outline,
            ),
            label: Text(todo.isDone ? 'Mark as Pending' : 'Mark as Completed'),
          ),
        ],
      ),
    );
  }
}
