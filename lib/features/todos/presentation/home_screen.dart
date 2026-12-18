import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import 'todo_actions.dart';
import 'todos_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.titleMedium!;

    return Scaffold(
      appBar: AppBar(title: const Text('My To-Dos')),
      body: todos.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No to-dos yet.'),
                  const SizedBox(height: AppSpacing.m),
                  FilledButton(
                    onPressed: () => context.push('/todo/new'),
                    child: const Text('Add your first todo'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                final due = todo.dueDate;
                return ListTile(
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) =>
                        ref.read(todosProvider.notifier).toggle(todo.id),
                  ),
                  // Motion: the style changes smoothly when completed.
                  title: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 250),
                    style: textStyle.copyWith(
                      decoration:
                          todo.isDone ? TextDecoration.lineThrough : null,
                      color: todo.isDone ? scheme.outline : null,
                    ),
                    child: Text(todo.title),
                  ),
                  subtitle: due == null
                      ? null
                      : Text(
                          'Due ${MaterialLocalizations.of(context).formatMediumDate(due)}',
                        ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Delete',
                    onPressed: () => deleteWithUndo(context, ref, todo),
                  ),
                  onTap: () => context.push('/todo/${todo.id}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add todo',
        onPressed: () => context.push('/todo/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
