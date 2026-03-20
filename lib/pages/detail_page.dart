import 'package:flutter/material.dart';
import '../data/recette.dart';

class DetailPage extends StatelessWidget {
  final Recette recette;
  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const DetailPage({
    super.key,
    required this.recette,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFavori = favoris.contains(recette);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          recette.titre,
          style: const TextStyle(fontSize: 22),
        ),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(
              isFavori ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
              size: 28,
            ),
            onPressed: () {
              onToggleFavoris(recette);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo en haut avec AspectRatio
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 9, //  ratio fixe
                child: Image.asset(
                  recette.image,
                  fit: BoxFit.contain,
                  width: double.infinity,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Infos pratiques
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.timer, color: Colors.green, size: 26),
                      const SizedBox(width: 6),
                      Text(
                        recette.duree,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 26),
                      const SizedBox(width: 6),
                      Text(
                        recette.difficulte,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            //  Ingrédients
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Ingrédients",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...recette.ingredients.map(
                        (ing) => Text(
                      "• $ing",
                      style: const TextStyle(fontSize: 20, height: 1.8),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Étapes de préparation numérotées
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Préparation",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...recette.etapes.asMap().entries.map(
                        (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        "${entry.key + 1}. ${entry.value}",
                        style: const TextStyle(fontSize: 20, height: 1.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
