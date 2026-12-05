import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'shared/themes/app_theme.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/auth/welcome_screen.dart';
import 'features/auth/create_vault_screen.dart';
import 'features/auth/unlock_vault_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/files/files_screen.dart';
import 'features/media_player/media_viewer_screen.dart';
import 'features/trash/trash_screen.dart';
import 'features/settings/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: ElmajikuVaultApp()));
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/create_vault',
        builder: (context, state) => const CreateVaultScreen(),
      ),
      GoRoute(
        path: '/unlock',
        builder: (context, state) => const UnlockVaultScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/files',
        builder: (context, state) => const FilesScreen(),
      ),
      GoRoute(
        path: '/viewer',
        builder: (context, state) {
          // Extract the FileEntry passed as extra
          final fileEntry = state.extra as dynamic; 
          return MediaViewerScreen(fileEntry: fileEntry);
        },
      ),
      GoRoute(
        path: '/trash',
        builder: (context, state) => const TrashScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});

class ElmajikuVaultApp extends ConsumerWidget {
  const ElmajikuVaultApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'ELMAJIKU Vault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, // Default to dark theme as requested
      routerConfig: router,
      builder: (context, child) {
        // Enforce RTL directionality globally
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
