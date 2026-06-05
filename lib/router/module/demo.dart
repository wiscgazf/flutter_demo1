import 'package:flutter/material.dart';
import 'package:flutter_demo1/demo/Demo2.dart';
import 'package:flutter_demo1/demo/Demo3.dart';
import 'package:flutter_demo1/demo/Demo4.dart';
import 'package:flutter_demo1/demo/demo1.dart';
import 'package:go_router/go_router.dart';
import 'package:swipeable_page_route/swipeable_page_route.dart';

class DemoRouter {
  static final GoRoute _demo1Page = GoRoute(
    path: '/demo1',
    name: 'Demo1',
    pageBuilder: (BuildContext context, GoRouterState state) {
      return SwipeablePage(
        builder: (BuildContext context) {
          return const Demo1Page();
        },
      );
    },
  );

  static final GoRoute _demo2Page = GoRoute(
    path: '/demo2',
    name: 'Demo2',
    pageBuilder: (BuildContext context, GoRouterState state) {
      return SwipeablePage(
        canOnlySwipeFromEdge: true,
        builder: (BuildContext context) {
          return const Demo2Page();
        },
      );
    },
  );

  static final GoRoute _demo3Page = GoRoute(
    path: '/demo3',
    name: 'Demo3',
    pageBuilder: (BuildContext context, GoRouterState state) {
      return SwipeablePage(
        canOnlySwipeFromEdge: true,
        builder: (BuildContext context) {
          return const Demo3Page();
        },
      );
    },
  );

  static final GoRoute _demo4Page = GoRoute(
    path: '/demo4',
    name: 'Demo4',
    pageBuilder: (BuildContext context, GoRouterState state) {
      return SwipeablePage(
        canOnlySwipeFromEdge: true,
        builder: (BuildContext context) {
          return const Demo4Page();
        },
      );
    },
  );

  static List<GoRoute> get routes => [
    _demo1Page,
    _demo2Page,
    _demo3Page,
    _demo4Page,
  ];
}
