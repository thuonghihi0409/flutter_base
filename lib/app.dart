import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'core/di/service_locator.dart';

import 'core/routing/app_router.dart';
import 'core/services/language_service.dart';
import 'core/services/theme_service.dart';
import 'core/providers/theme_provider.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

import 'l10n/app_localizations.dart';
import 'widgets/global_dismiss_wrapper.dart';

class App extends StatelessWidget {
  const App({super.key, required this.flavor});
  final String flavor;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone X design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider<LanguageService>(
              create: (context) => sl<LanguageService>(),
            ),
            ChangeNotifierProvider<ThemeProvider>(
              create: (context) => sl<ThemeProvider>()..initializeTheme(),
            ),
          ],
          child: Consumer2<LanguageService, ThemeProvider>(
            builder: (context, languageService, themeProvider, child) {
              final themeService = sl<ThemeService>();
              final appTheme = AppTheme(themeService);

              return MultiBlocProvider(
                providers: [
                  BlocProvider<AuthBloc>(create: (context) => sl<AuthBloc>()),
                ],
                child: MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  title: 'demo ($flavor)',
                  theme: appTheme.light,
                  darkTheme: appTheme.dark,
                  themeMode:
                      themeProvider.brightnessMode == BrightnessMode.system
                      ? ThemeMode.system
                      : (themeProvider.isDarkMode
                            ? ThemeMode.dark
                            : ThemeMode.light),
                  routerConfig: appRouter,
                  locale: languageService.currentLocale,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: LanguageService.supportedLocales,
                  // Global behavior for dismissing keyboard and popups
                  builder: (context, child) {
                    return GlobalDismissWrapper(child: child!);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
