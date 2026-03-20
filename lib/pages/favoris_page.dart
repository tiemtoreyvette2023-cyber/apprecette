import 'package:flutter/material.dart';
import '../data/recette.dart';
import '../pages/detail_page.dart';

class FavorisPage extends StatelessWidget {
  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const FavorisPage({
    super.key,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Favoris"),
        backgroundColor: Colors.red,
      ),
      body: favoris.isEmpty
          ? const Center(
        child: Text("Aucun favori pour le moment."),
      )
          : ListView.builder(
        itemCount: favoris.length,
        itemBuilder: (context, index) {
          final recette = favoris[index];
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
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  onToggleFavoris(recette); // ✅ supprime des favoris
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      recette: recette,
                      favoris: favoris,
                      onToggleFavoris: onToggleFavoris,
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
