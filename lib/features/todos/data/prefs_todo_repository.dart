import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/models.dart';
import '../../../domain/todo_repository.dart';

/// Saves to-dos on the device, so they survive a restart or a page refresh.
class PrefsTodoRepository implements TodoRepository {
  PrefsTodoRepository(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'todos';

  @override
  List<Todo> load() {
    final text = _prefs.getString(_key);
    if (text == null) return []; // first launch: empty list
    final list = jsonDecode(text) as List<dynamic>;
    return [
      for (final item in list) Todo.fromJson(item as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> save(List<Todo> todos) async {
    final text = jsonEncode([for (final t in todos) t.toJson()]);
    await _prefs.setString(_key, text);
  }
}
