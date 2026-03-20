import 'package:flutter/material.dart';
import 'nav_bar.dart';
import '../components/recette_data.dart';
import '../pages/categories_page.dart';
import '../data/recette.dart';

class HomePage extends StatelessWidget {
  final bool isDarkTheme;
  final bool isFrenchLanguage;
  final Function(bool) onToggleTheme;
  final Function(bool) onToggleLanguage;
  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const HomePage({
    super.key,
    required this.isDarkTheme,
    required this.isFrenchLanguage,
    required this.onToggleTheme,
    required this.onToggleLanguage,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isFrenchLanguage ? "Saveurs Locales" : "Local Flavors"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      drawer: NavBar(
        entrees: entrees,
        plats: plats,
        desserts: desserts,
        boissons: boissons,
        onToggleTheme: onToggleTheme,
        onToggleLanguage: onToggleLanguage,
        isDarkTheme: isDarkTheme,
        isFrenchLanguage: isFrenchLanguage,
        favoris: favoris,
        onToggleFavoris: onToggleFavoris,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/image.jpg",
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isFrenchLanguage
                      ? "Bienvenue dans Saveurs Locales."
                      : "Welcome to Local Flavors.",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 6,
                        color: Colors.black87
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  isFrenchLanguage
                      ? "Que souhaitez-vous cuisiner aujourd'hui ?\n\n"
                      "Réalisez les meilleures recettes chez vous\n"
                      "Nous vous proposons les meilleures recettes Locales"
                      : "What would you like to cook today?\n\n"
                      "Make the best recipes at home\n"
                      "We offer you the best local recipes",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoriesPage(
                          entrees: entrees,
                          plats: plats,
                          desserts: desserts,
                          boissons: boissons,
                          favoris: favoris,
                          onToggleFavoris: onToggleFavoris,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    isFrenchLanguage ? "Voir plus" : "See more",
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}