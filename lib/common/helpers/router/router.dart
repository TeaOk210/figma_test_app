import 'package:auto_route/auto_route.dart';

import 'router.gr.dart';
export 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  final List<AutoRoute> routes = [
    AutoRoute(page: Page1Route.page, initial: true),
    AutoRoute(page: Page2Route.page),
  ];
}
