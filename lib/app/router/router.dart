import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:post_test/app/router/app_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.feed,
  debugLogDiagnostics: true,
  routes: AppRoutes.routes,
);
