import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';
import '../../../domain/todo_repository.dart';
import '../data/in_memory_todo_repository.dart';

final todoRepoProvider = Provider<TodoRepository>(
  (ref) => InMemoryTodoRepository(),
);

class TodosNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => ref.watch(todoRepoProvider).load();

  void add(String title, {String note = '', DateTime? dueDate}) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      note: note,
      dueDate: dueDate,
    );
    _update([todo, ...state]); // newest goes on top
  }

  void update(String id, String title, String note, DateTime? dueDate) {
    _update([
      for (final t in state)
        t.id == id
            ? Todo(
                id: t.id,
                title: title,
                note: note,
                dueDate: dueDate, // null removes the due date
                isDone: t.isDone,
              )
            : t,
    ]);
  }

  void toggle(String id) {
    _update([
      for (final t in state) t.id == id ? t.copyWith(isDone: !t.isDone) : t,
    ]);
  }

  void remove(String id) {
    _update([for (final t in state) if (t.id != id) t]);
  }

  /// Puts a deleted to-do back where it was (used by Undo).
  void restore(Todo todo, int index) {
    final list = [...state];
    list.insert(index.clamp(0, list.length), todo);
    _update(list);
  }

  // Always create a new list, so Riverpod notices the change.
  void _update(List<Todo> todos) {
    state = todos;
    ref.read(todoRepoProvider).save(todos);
  }
}

final todosProvider =
    NotifierProvider<TodosNotifier, List<Todo>>(TodosNotifier.new);
