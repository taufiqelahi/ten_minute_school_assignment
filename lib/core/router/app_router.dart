import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:school_notice/feature/presentation/screens/notice_screen.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const notices = '/';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        name: 'notices',
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
}