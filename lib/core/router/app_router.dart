import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/items/presentation/providers/item_provider.dart';
import '../../features/notes/presentation/providers/note_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/items/presentation/screens/items_list_screen.dart';
import '../../features/items/presentation/screens/item_form_screen.dart';
import '../../features/notes/presentation/screens/notes_list_screen.dart';
import '../../features/notes/presentation/screens/note_form_screen.dart';
import '../../features/showcase/presentation/screens/showcase_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../di/app_shell.dart';
import '../../features/items/domain/entities/item_entity.dart';
import '../../features/notes/domain/entities/note_entity.dart';

class AppRouter {
  static GoRouter get router => GoRouter(
        initialLocation: '/',
        redirect: (BuildContext context, GoRouterState state) {
          final authProvider = context.read<AuthProvider>();
          final isAuthenticated = authProvider.state == AuthState.authenticated;
          
          final isGoingToLogin = state.matchedLocation == '/login';

          if (!isAuthenticated && !isGoingToLogin) {
            return '/login';
          }
          if (isAuthenticated && isGoingToLogin) {
            return '/';
          }
          
          return null;
        },
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          ShellRoute(
            builder: (context, state, child) {
              return AppShell(child: child);
            },
            routes: [
              GoRoute(
                path: '/',
                redirect: (_, __) => '/home',
              ),
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
              GoRoute(
                path: '/items',
                builder: (context, state) => const ItemsListScreen(),
              ),
              GoRoute(
                path: '/notes',
                builder: (context, state) => const NotesListScreen(),
              ),
              GoRoute(
                path: '/showcase',
                builder: (context, state) => const ShowcaseScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/items/create',
            builder: (context, state) => const ItemFormScreen(),
          ),
          GoRoute(
            path: '/items/edit',
            builder: (context, state) {
              final item = state.extra as ItemEntity?;
              return ItemFormScreen(item: item);
            },
          ),
          GoRoute(
            path: '/notes/create',
            builder: (context, state) => const NoteFormScreen(),
          ),
          GoRoute(
            path: '/notes/edit',
            builder: (context, state) {
              final note = state.extra as NoteEntity?;
              return NoteFormScreen(note: note);
            },
          ),
        ],
      );
}
