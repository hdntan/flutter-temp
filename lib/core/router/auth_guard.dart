import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_state.dart';
import 'route_names.dart';

String? authGuard(
  GoRouterState state,
  AsyncValue<AuthState> auth,
  bool firstLaunch,
) {
  final location = state.matchedLocation;
  // Let splash handle its own timing
  if (location == RouteNames.splash) return null;

  final isAuthRoute = location.startsWith('/auth');
  final isOnboarding = location == RouteNames.onboarding;

  return auth.when(
    loading: () => null,
    error: (_, __) => RouteNames.login,
    data: (s) => switch (s) {
      Unknown() => null,
      Unauthenticated()
          when firstLaunch && !isOnboarding && !isAuthRoute =>
        RouteNames.onboarding,
      Unauthenticated()
          when !firstLaunch && !isAuthRoute && !isOnboarding =>
        RouteNames.login,
      Authenticated()
          when isAuthRoute || isOnboarding || location == RouteNames.splash =>
        RouteNames.home,
      _ => null,
    },
  );
}
