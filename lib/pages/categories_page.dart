import 'package:flutter/material.dart';
import '../data/recette.dart';
import '../pages/detail_page.dart';

class CategoriesPage extends StatelessWidget {
  final List<Recette> entrees;
  final List<Recette> plats;
  final List<Recette> desserts;
  final List<Recette> boissons;

  final List<Recette> favoris;
  final Function(Recette) onToggleFavoris;

  const CategoriesPage({
    super.key,
    required this.entrees,
    required this.plats,
    required this.desserts,
    required this.boissons,
    required this.favoris,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catégories"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête avec image, titre et sous-titre
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/restaurant.jpg"),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black54,
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Saveurs du Burkina",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Découvrez les recettes traditionnelles.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Grille 2 colonnes pour les catégories
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildCategoryCard(
                    context,
                    title: "Entrées",
                    count: entrees.length,
                    image: "assets/images/entre.jpg",
                    recettes: entrees,
                  ),
                  _buildCategoryCard(
                    context,
                    title: "Plats Principaux",
                    count: plats.length,
                    image: "assets/images/implat.jpg",
                    recettes: plats,
                  ),
                  _buildCategoryCard(
                    context,
                    title: "Desserts",
                    count: desserts.length,
                    image: "assets/images/deg.jpg",
                    recettes: desserts,
                  ),
                  _buildCategoryCard(
                    context,
                    title: "Boissons",
                    count: boissons.length,
                    image: "assets/images/bissa.jpg",
                    recettes: boissons,
                  ),
                ],
              ),
            ),

            // ✅ Texte d'appréciation en bas de page
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.restaurant_menu,
                    color: Colors.green,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Merci de cuisiner avec nous !",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Chaque recette est une invitation à découvrir "
                        "la richesse et la diversité de la cuisine burkinabè. "
                        "Bon appétit et bonne cuisine !",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.green.shade800,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.favorite, color: Colors.red, size: 18),
                      SizedBox(width: 6),
                      Text(
                        "Fait avec passion au Burkina Faso",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context, {
        required String title,
        required int count,
        required String image,
        required List<Recette> recettes,
      }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Scaffold(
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
                      trailing: IconButton(
                        icon: Icon(
                          favoris.contains(recette)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        onPressed: () => onToggleFavoris(recette),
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
            ),
          ),
        );
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$count recettes",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1B5E20),
                      fontStyle: FontStyle.italic,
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