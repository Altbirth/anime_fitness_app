import 'package:anime_fitness_app/features/home/presentation/home_page.dart';
import 'package:anime_fitness_app/features/profil/presentation/profile.dart';
import 'package:anime_fitness_app/features/session/presentation/session.dart';
import 'package:anime_fitness_app/shared/widgets/nav/bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum AppRoute {home, sessions, profile}

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => BottoNavScaffold(shell: shell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/home',
                  name: AppRoute.home.name,
                  pageBuilder: (c,s)=> const NoTransitionPage(child: HomePage())
                  ),
              ]
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/sessions',
                  name: AppRoute.sessions.name,
                  pageBuilder: (c,s)=> const NoTransitionPage(child: SessionsPage())
                  ),
              ]
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/profile',
                  name: AppRoute.profile.name,
                  pageBuilder: (c,s)=> const NoTransitionPage(child: ProfilePage())
                  ),
              ]
            ),
          ]
        )
    ]
    );
}