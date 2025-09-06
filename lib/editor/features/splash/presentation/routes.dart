

import 'package:dream/editor/core/extensions/string.dart';
import 'package:dream/editor/core/functions/transitions.dart';
import 'package:dream/editor/core/navigation/pages.dart';
import 'package:dream/editor/features/splash/presentation/pages/splash.dart';
import 'package:go_router/go_router.dart';

final List<GoRoute> splashRoutes = [
 GoRoute(
  path: Pages.splash.path,
  name: Pages.splash,
  pageBuilder: (_, __) => CustomTransitionPage(
   child: const Splash(),
   transitionDuration: const Duration(milliseconds: 500),
   reverseTransitionDuration: const Duration(milliseconds: 500),
   transitionsBuilder: navigationSlideTransition,
  ),
 ),
];