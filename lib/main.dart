import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'data/recette.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkTheme = false;
  bool isFrenchLanguage = true;

  final List<Recette> favoris = [];

  void onToggleFavoris(Recette recette) {
    setState(() {
      if (favoris.contains(recette)) {
        favoris.remove(recette);
      } else {
        favoris.add(recette);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: isFrenchLanguage ? 'Saveurs Locales' : 'Local Flavors',
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: HomePage(
        isDarkTheme: isDarkTheme,
        isFrenchLanguage: isFrenchLanguage,
        onToggleTheme: (val) => setState(() => isDarkTheme = val),
        onToggleLanguage: (val) => setState(() => isFrenchLanguage = val),
        favoris: favoris,
        onToggleFavoris: onToggleFavoris,
      ),
    );
  }
}