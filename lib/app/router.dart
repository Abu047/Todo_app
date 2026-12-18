import 'package:go_router/go_router.dart';

import '../features/todos/presentation/home_screen.dart';
import '../features/todos/presentation/todo_detail_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        // 'todo/new' must come before 'todo/:id', or "new" is read as an id.
        GoRoute(
          path: 'todo/new',
          builder: (context, state) => const TodoDetailScreen(),
        ),
        GoRoute(
          path: 'todo/:id',
          builder: (context, state) =>
              TodoDetailScreen(id: state.pathParameters['id']),
        ),
      ],
    ),
  ],
);
