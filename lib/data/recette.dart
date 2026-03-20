import 'package:flutter/material.dart';

class Recette {
  final String titre;
  final String description;
  final String image;
  final List<String> ingredients;
  final List<String> etapes;
  final String duree;
  final String difficulte;

  Recette({
    required this.titre,
    required this.description,
    required this.image,
    required this.ingredients,
    required this.etapes,
    required this.duree,
    required this.difficulte,
  });
}
