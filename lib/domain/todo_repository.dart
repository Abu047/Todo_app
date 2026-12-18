import 'models.dart';

/// Where to-dos are stored. The app only depends on this interface.
abstract interface class TodoRepository {
  List<Todo> load();
  Future<void> save(List<Todo> todos);
}
