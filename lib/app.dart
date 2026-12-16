import 'package:flutter/material.dart';
import 'package:pocket_tracker/provider/theme_provider.dart';
import 'package:pocket_tracker/import.dart';
class App extends StatelessWidget {
App({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Money Flow',
      routes: AppRoute.routes,
      initialRoute: AppRoute.splash,
      theme: lightmode,
      darkTheme: darkmode,
      navigatorObservers: [routeObserver],
      themeMode: themeProvider.isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }
}
