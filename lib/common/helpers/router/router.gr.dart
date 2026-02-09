// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:figma_test_app/pages/page1/page1.dart' as _i1;
import 'package:figma_test_app/pages/page2/page2.dart' as _i2;

/// generated route for
/// [_i1.Page1Page]
class Page1Route extends _i3.PageRouteInfo<void> {
  const Page1Route({List<_i3.PageRouteInfo>? children})
    : super(Page1Route.name, initialChildren: children);

  static const String name = 'Page1Route';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.Page1Page();
    },
  );
}

/// generated route for
/// [_i2.Page2Page]
class Page2Route extends _i3.PageRouteInfo<void> {
  const Page2Route({List<_i3.PageRouteInfo>? children})
    : super(Page2Route.name, initialChildren: children);

  static const String name = 'Page2Route';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.Page2Page();
    },
  );
}
