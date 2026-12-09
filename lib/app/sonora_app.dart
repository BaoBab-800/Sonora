import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sonora/core/theme/theme.dart';
import 'package:sonora/core/l10n/l10n.dart';
import 'package:sonora/core/providers/player_providers.dart';
import 'package:sonora/core/providers/settings_providers.dart';

import 'app_router.dart';
import 'app_bootstrap.dart' as bootstrap;

class SonoraApp extends ConsumerStatefulWidget {
  const SonoraApp({super.key});

  @override
  ConsumerState<SonoraApp> createState() => _SonoraAppState();
}

class _SonoraAppState extends ConsumerState<SonoraApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached) {
      unawaited(_disposePlayers());
    }
  }

  Future<void> _disposePlayers() async {
    await bootstrap.audioHandler.stop();
    await bootstrap.audioHandler.attachController(null);
    ref.read(selectedPlayerIdProvider.notifier).state = null;
    await ref.read(playerManagerProvider).disposeAll();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);

    return settings.when(
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('$error'),
      data: (settings) {
        return MaterialApp.router(
          title: 'Sonora',

          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: settings.themeMode,

          locale: settings.locale,
          supportedLocales: L10n.supportedLocales,
          localizationsDelegates: L10n.localizationsDelegates,

          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
