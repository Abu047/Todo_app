import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/domain/models.dart';
import 'package:todo_app/features/todos/presentation/todo_detail_screen.dart';
import 'package:todo_app/features/todos/presentation/todos_providers.dart';

void main() {
  test('new to-dos go on top and can be completed', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(todosProvider.notifier);

    notifier.add('First');
    notifier.add('Second');
    expect(container.read(todosProvider).first.title, 'Second');

    notifier.toggle(container.read(todosProvider).first.id);
    expect(container.read(todosProvider).first.isDone, true);
  });

  test('a deleted to-do can be restored to its place', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(todosProvider.notifier);

    notifier.add('A');
    notifier.add('B'); // list: B, A
    final b = container.read(todosProvider).first;

    notifier.remove(b.id);
    expect(container.read(todosProvider).length, 1);

    notifier.restore(b, 0);
    expect(container.read(todosProvider).first.title, 'B');
  });

  test('update changes the note and can remove the due date', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(todosProvider.notifier);

    notifier.add('A', dueDate: DateTime(2026, 1, 2));
    final id = container.read(todosProvider).first.id;

    notifier.update(id, 'A2', 'my note', null);
    final t = container.read(todosProvider).first;
    expect(t.title, 'A2');
    expect(t.note, 'my note');
    expect(t.dueDate, isNull);
  });

  test('a to-do survives toJson and fromJson', () {
    final todo = Todo(
      id: '1',
      title: 'T',
      note: 'N',
      dueDate: DateTime(2026, 5, 6),
      isDone: true,
    );
    final copy = Todo.fromJson(todo.toJson());
    expect(copy.title, 'T');
    expect(copy.note, 'N');
    expect(copy.dueDate, DateTime(2026, 5, 6));
    expect(copy.isDone, true);
  });

  testWidgets('Save is disabled until a title is typed', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: TodoDetailScreen())),
    );

    var save = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(save.onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'Hello');
    await tester.pump();

    save = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(save.onPressed, isNotNull);
  });

  testWidgets('an unknown id shows "Todo not found"', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: TodoDetailScreen(id: 'does-not-exist')),
      ),
    );

    expect(find.text('Todo not found'), findsOneWidget);
  });
}
