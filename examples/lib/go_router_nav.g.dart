// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'go_router_nav.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$productRoute];

RouteBase get $productRoute => GoRouteData.$route(
  path: '/product/:id',
  hasOverriddenOnExit: false,
  factory: $ProductRoute._fromState,
);

mixin $ProductRoute on GoRouteData {
  static ProductRoute _fromState(GoRouterState state) =>
      ProductRoute(id: state.pathParameters['id']!);

  ProductRoute get _self => this as ProductRoute;

  @override
  String get location =>
      GoRouteData.$location('/product/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
