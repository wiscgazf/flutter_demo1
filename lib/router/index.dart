import 'package:flutter_demo1/router/module/app.dart';
import 'package:go_router/go_router.dart';

final GoRouter routerConf = GoRouter(
  routes: AppRouter.routes,
  initialLocation: '/login',
);
