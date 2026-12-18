import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
          ? const Center(child: Text('No to-dos yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                // Swipe left to delete.
                return Dismissible(
                  key: ValueKey(todo.id),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => deleteWithUndo(context, ref, todo),
                  background: Container(
                    color: scheme.errorContainer,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: Icon(Icons.delete, color: scheme.onErrorContainer),
                  ),
                  child: ListTile(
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
                    subtitle: todo.description.isEmpty
                        ? null
                        : Text(
                            todo.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Delete',
                      onPressed: () => deleteWithUndo(context, ref, todo),
                    ),
                    onTap: () => context.push('/todos/${todo.id}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showTodoDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add To-Do'),
      ),
    );
  }
}
