import 'package:flutter/material.dart';
import '../data/recette.dart';
import '../pages/detail_page.dart';

class CategoryPage extends StatelessWidget {
  final String title;
  final List<Recette> recettes;

  // ✅ Ajout : liste des favoris et callback
  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const CategoryPage({
    super.key,
    required this.title,
    required this.recettes,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          final recette = recettes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                recette.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(recette.titre),
              subtitle: Text(recette.description),
              trailing: Icon(
                favoris.contains(recette)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      recette: recette,
                      favoris: favoris,              // ✅ passe la liste
                      onToggleFavoris: onToggleFavoris, // ✅ passe le callback
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
