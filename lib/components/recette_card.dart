import 'package:flutter/material.dart';
import '../data/recette.dart';
import '../components/recette_data.dart';

class RecetteCard extends StatelessWidget {
  final Recette recette;
  final VoidCallback onTap;

  const RecetteCard({super.key, required this.recette, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: SizedBox(
          width:50,
          height: 50,
          child: Image.asset(recette.image, fit: BoxFit.cover),
        ),
        title: Text(recette.titre),
        subtitle: Text(recette.description),
        onTap: onTap,
        trailing: IconButton(
          icon: Icon(
            favoris.contains(recette) ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
          ),
          onPressed: () {
            if (favoris.contains(recette)) {
              favoris.remove(recette);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Retiré des favoris")),
              );
            } else {
              favoris.add(recette);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ajouté aux favoris")),
              );
            }
          },
        ),
      ),
    );
  }
}
