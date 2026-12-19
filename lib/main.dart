import 'package:fintrack/controller/controller/theme/theme_provider.dart';
import 'package:fintrack/controller/service/theme/theme_service.dart';
import 'package:fintrack/core/app_providers.dart';
import 'package:fintrack/core/routes/app_router.dart';
import 'package:fintrack/core/services/local_storage/local_storage_service.dart';
import 'package:fintrack/core/themes/app_theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void runMainApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  runApp(const AppProviders(child: FinTrack()));
}

class FinTrack extends StatefulWidget {
  const FinTrack({super.key});

  @override
  State<FinTrack> createState() => _FinTrackState();
}

class _FinTrackState extends State<FinTrack> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeTheme();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setOrientation();
    });
  }

  void _setOrientation() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  @override
  void didChangePlatformBrightness() {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    if (themeProvider.themeMode == ThemeService.SYSTEM_MODE) {
      themeProvider.updateThemeBasedOnMode(context);
    }
    super.didChangePlatformBrightness();
  }

  void _initializeTheme() async {
    await Provider.of<ThemeProvider>(
      context,
      listen: false,
    ).initialize(context);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final ThemeMode materialThemeMode = switch (themeProvider.themeMode) {
          0 => ThemeMode.system,
          1 => ThemeMode.light,
          2 => ThemeMode.dark,
          _ => ThemeMode.system,
        };
        return MaterialApp.router(
          title: 'Fintrack',
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter,
          restorationScopeId: 'fintrack_app',
          themeMode: materialThemeMode,
          theme: ThemeStyle.appThemeStyle(context, false),
          darkTheme: ThemeStyle.appThemeStyle(context, true),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.0)),
              child: child!,
            );
          },
        );
      },
    );
  }
}
