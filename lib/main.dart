import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/country_provider.dart';
import 'theme/theme_provider.dart';
import 'screens/home_screen.dart';
import 'theme/background_color_provider.dart';

void main() {
  runApp(const CountryExplorerApp());
}

class CountryExplorerApp extends StatelessWidget {
  const CountryExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountryProvider()..fetchCountries()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => BackgroundColorProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          final bg = context.watch<BackgroundColorProvider>().color;
          return MaterialApp(
            title: 'Country Explorer',
            debugShowCheckedModeBanner: false,
            themeMode: theme.isDark ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
              scaffoldBackgroundColor: bg,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
              useMaterial3: true,
              scaffoldBackgroundColor: bg,
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
