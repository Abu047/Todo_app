import 'package:go_router/go_router.dart';

import '../features/todos/presentation/home_screen.dart';
import '../features/todos/presentation/todo_detail_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'todos/:id',
          builder: (context, state) =>
              TodoDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);
