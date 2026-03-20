import 'package:flutter/material.dart';
import '../pages/categories_page.dart';
import '../data/recette.dart';
import '../pages/settings_page.dart';
import '../pages/favoris_page.dart';

class NavBar extends StatelessWidget {
  final List<Recette> entrees;
  final List<Recette> plats;
  final List<Recette> desserts;
  final List<Recette> boissons;
  final Function(bool) onToggleTheme;
  final Function(bool) onToggleLanguage;
  final bool isDarkTheme;
  final bool isFrenchLanguage;
  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const NavBar({
    super.key,
    required this.entrees,
    required this.plats,
    required this.desserts,
    required this.boissons,
    required this.onToggleTheme,
    required this.onToggleLanguage,
    required this.isDarkTheme,
    required this.isFrenchLanguage,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              isFrenchLanguage ? 'Saveurs Locales' : 'Local Flavors',
            ),
            accountEmail: const Text(""),
            currentAccountPicture: const CircleAvatar(
              child: ClipOval(
                child: Image(
                  image: AssetImage('assets/images/image.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            decoration: const BoxDecoration(color: Colors.green),
          ),

          ListTile(
            leading: const Icon(Icons.category, color: Colors.green),
            title: Text(isFrenchLanguage ? 'Catégories' : 'Categories'),
            onTap: () {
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
          ),

          ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: Text(isFrenchLanguage ? 'Favoris' : 'Favorites'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavorisPage(
                    favoris: favoris,
                    onToggleFavoris: onToggleFavoris,
                  ),
                ),
              );
            },
          ),

          const Divider(thickness: 1, color: Colors.grey),

          ListTile(
            leading: const Icon(Icons.settings, color: Colors.green),
            title: Text(
              isFrenchLanguage ? "Paramètres" : "Settings",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsPage(
                    isDarkTheme: isDarkTheme,
                    isFrenchLanguage: isFrenchLanguage,
                    onToggleTheme: onToggleTheme,
                    onToggleLanguage: onToggleLanguage,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}