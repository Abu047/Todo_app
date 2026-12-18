import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/presentation/todos_providers.dart';

void main() {
  test('new to-dos go on top and can be completed', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(todosProvider.notifier);

    notifier.add('First', '');
    notifier.add('Second', '');
    expect(container.read(todosProvider).first.title, 'Second');

    notifier.toggle(container.read(todosProvider).first.id);
    expect(container.read(todosProvider).first.isDone, true);
  });

  test('a deleted to-do can be restored to its place', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(todosProvider.notifier);

    notifier.add('A', '');
    notifier.add('B', ''); // list: B, A
    final b = container.read(todosProvider).first;

    notifier.remove(b.id);
    expect(container.read(todosProvider).length, 1);

    notifier.restore(b, 0);
    expect(container.read(todosProvider).first.title, 'B');
  });
}
