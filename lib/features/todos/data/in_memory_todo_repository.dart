import '../../../domain/models.dart';
import '../../../domain/todo_repository.dart';

/// Keeps to-dos in memory, so they are lost when the app restarts.
class InMemoryTodoRepository implements TodoRepository {
  List<Todo> _todos = [];

  @override
  List<Todo> load() => _todos;

  @override
  Future<void> save(List<Todo> todos) async => _todos = todos;
}
