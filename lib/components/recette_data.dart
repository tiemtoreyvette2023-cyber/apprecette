import 'package:flutter/material.dart';
import '../data/recette.dart';

// Entrées
final entrees = [
  Recette(
    titre: "Salade",
    description: "Entrée fraîche et locale",
    image: "assets/categories/entrees/salade.jpg",
    ingredients: ["Laitue",
      "Tomates", "Concombre",
      "Huile d’olive",
      "Sel, poivre"],
    etapes: [
      "Laver et couper les légumes.",
      "Mélanger dans un saladier.",
      "Assaisonner avec huile, sel et poivre.",
      "Servir frais."
    ],
    duree: "30 minutes",
    difficulte: "Facile",
  ),
  Recette(
    titre: "Degue",
    description: "Entrée simple et savoureuse",
    image: "assets/categories/entrees/degue.webp",
    ingredients: ["Couscous de mil", "Yaourt nature", "Sucre", "Lait concentré"],
    etapes: [
      "Cuire le couscous de mil.",
      "Laisser refroidir.",
      "Mélanger avec yaourt, sucre et lait.",
      "Servir frais."
    ],
    duree: "1h minutes",
    difficulte: "Moyen",
  ),

  Recette(
    titre: "Aloco",
    description: "Entrée simple et savoureuse",
    image: "assets/categories/entrees/aloco.jpg",
    ingredients: [
      "Bananes plantain mûres",
      "Huile de friture",
      "Sel"
    ],
    etapes: [
      "Éplucher et couper les bananes en rondelles.",
      "Chauffer l'huile dans un poêle.",
      "Faire frire les rondelles jusqu'à ce qu'elles soient dorées.",
      "Égoutter et saler.",
      "Servir chaud. "
    ],
    duree: "1h minutes",
    difficulte:"Facile"

  ),
  Recette(
    titre: "Zamnè(graines d'acacia macrostachya)",
    description: "Entrée simple et savoureuse",
    image: "assets/categories/entrees/zamné.jpg",
    ingredients: [
     "Graines de zamnè",
     "Potasse (pour attendrerir et nettoyer les graines)",
     "Eau",
    ],
    etapes: [
     "Trier et laver soigneusement les graines de zamnè."
     "Les cuire environ 30 minutes dans de l'eau bouillante."
     "Ajouter de la potasse, puis laver à grande eau 2 à 3 fois pour enlever l'amertume."
     "Disposer les graines dans un couscoussier."
     "Laisser cuire à la vapeur environ 1 heure."
     "Servir chaud."
    ],
    duree: "1h minutes",
    difficulte:"Facile"
  ),

  Recette(
    titre: "Brochette de Boeuf",
    description: "Entrée simple et delicieux",
    image: "assets/categories/entrees/boeuf.jpg",
    ingredients: [
      "La viande de boeuf(coupés de dés)",
      "Tomate",
      "Poivrons verts, persil, Ail",
      "Huile",
      "Sel",
      "Arome Maggi"
    ],
    etapes: [
      "Laver la viande.",
      "Ecraser les ingredients persil,ail,poivrons verts"
      "Précure la viande en ajoutant les ingrédients ecrasés.",
      "Mettre un peu de sel, l'huile et la moutarde."
          " Mélanger et laisser mariner 30 min.",
     " Monter les brochettes en alternant viande et légumes."
     " Griller au feu de bois ou au barbecue environ 10 min en"
         " retournant régulièrement."
      "Servir avec de poudre de piment."
    ],
    duree: "1h minutes",
    difficulte:"Moyen"
  ),

  Recette(
      titre: "Gboflotto",
      description: "beignets sucrés du Faso ",
      image: "assets/categories/entrees/gboflotto.jpg",
      ingredients: [
        "Farine",
        " Levure de boulanger",
        "Sucre",
        "L'eau",
        "Oeuf",
        "Sucre vanillé",
        "Huile de friture"
      ],
      etapes: [
        "Mélanger farine, levure  dans un saladier.",
        "Ajoutez l'œuf et l'eau, bien battre pour obtenir une pâte homogène.",
        "Incorporer sucre vanillé.",
        "Laisser reposer 30 min."
        "Faire chauffer l'huile et frire des boules de pâte jusqu'à ce qu'elles soient dorées."
        "Égoutter et servir chaud en ajoutant le Sucre."
      ],
      duree: "1h minutes",
      difficulte:"Moyen"
  ),
  Recette(
      titre: "Bourmassa",
      description: "Entrée simple",
      image: "categories/entrees/bourmassa.jpg",
      ingredients: [
        "Farine" ,
            "levure de boulanger",
            "L'eau",
            "Huile de friture",
             "Poissons",
        "Oignon,Sel",
      ],
      etapes: [
        "Mélanger farine, levure  dans un saladier.",
        "Ajoutez  l'eau,  du Sel,bien battre pour obtenir une pâte homogène.",
        "Laisser reposer 30 min.",
        "Mettre les boules de pâte dans un plateau et ajouter le poissons cuire sur les boules de  pâte.",
        "Faire chauffer l'huile et frire des boules de pâte jusqu'à ce qu'elles soient dorées."
         "Égoutter et servir chaud."
      ],
      duree: "1h minutes",
      difficulte:"Moyen"
  ),
  Recette(
      titre: "Maassa",
      description: "Galettes de petit mil",
      image: "assets/categories/entrees/maassa.jpg",
      ingredients: [
        "Farine de petit mil",
        "Eau",
        "Sucre",
        "Huile"
        ],
      etapes: [
        "Mélanger la farine de petit mil avec de l'eau pour obtenir une pâte ferme.",
        "Laisser fermenter toute la nuit.",
        "Le lendemain, ajoutez un peu d'eau pour obtenir une pâte plus liquide (comme une pâte à crêpe).",
        "Ajouter du sucre selon goût."
        "Faire frire des petites galettes dans une poêle huilée jusqu'à ce qu'elles soient dorées."
      ],
      duree: "1jours ",
      difficulte:"Moyen"
  ),
];

// Plats principaux
final plats = [
  Recette(
    titre: "Babenda",
    description: "Plat principal typique du Burkina Faso",
    image: "assets/categories/plats/babenda.jpg",
    ingredients: ["Feuilles d’oseille",
      "Feuilles d’amarante", "Poudre d’arachide",
    "Riz", "Huile", "Piment"],
    etapes: [
      "Laver et couper les feuilles.",
      "Mettre les feuilles et laisser mijoter.",
      "Cuire le riz avec la poudre d’arachide.",
      "Assaisonner avec  piment.",
      "Servir chaud."
    ],
    duree: "1h30 minutes",
    difficulte:" Moyen",
  ),
  Recette(
    titre: "To au sauce Oseille",
    description: "Plat très nourrissant et énergétique.",
    image: "assets/categories/plats/to.jpg",
    ingredients: [
      "Farine de mil ou de maïs",
      "Eau",
      "Feuille d'oseille",
    "Oignon",
    "Tomates",
    "Poivre, Sel,Huile,"
    "Viande",
    "Arome Maggi",
    ],
    etapes: [
      "Faire bouillir l’eau.",
      "Ajouter progressivement la farine en remuant.",
      "Former une pâte homogène.",

      "Faire boullir les feuilles d'oseilles",
      "Decouper les oignons,tomates,poivrons",
      "Mettre l'huile dans la marmite ensuite, mettre les ingredients coupés dans l'huile",
      "Precure la viande et la mettre dans la marmite contenant les ingredients , mettre les asaisonnements",
      "Ajouter les feuilles précures et ajouter juste un peu d'eau ",
      "Laisser boullir"
          "Servir avec la sauce."

    ],
   duree: "1h minutes",
    difficulte: "Moyen",
  ),

  Recette(
    titre: "Benga",
    description: "Plat populaire au Burkina Faso, le Benga est un mélange de riz et de haricots secs, nourrissant et très apprécié pour sa simplicité et son goût riche.",
    image: "assets/categories/plats/benga.jpg",
    ingredients: [
     " Riz",
     " Haricots secs",
      "Eau"
   "   Huile",
      "Oignons",
      "Sel, poivre",
      "Potace",
    ],
    etapes: [
      "Faire tremper les haricots puis les cuire jusqu’à tendreté.",
      "Mettre la potace",
      "Ajouter le riz lavé et couvrir d’eau.",
      "Laisser cuire à feu doux.",
      "Assaisonner avec huile, oignons, sel et poivre.",
      "Servir chaud."
    ],
    duree: "1h 30 minutes",
    difficulte:"Moyen"
  ),

  Recette(
    titre: "Gnon",
    description: "Plat très nourrissant et énergétique.",
    image: "assets/categories/plats/gnon.jpg",
    ingredients: [
      "Feuille d'haricots",
      "Potace",
      "Sel",
      "Eau",
      "Couscous de maïs",

    ],
    etapes: [
      "Laver et Piler les feuilles d'haricots.",
      "Ajoutez un peu de potasse " ,
          "Ajouter la poudre de Couscous de maïs  progressivement en remuant.",
      "Melanger et Former des boules.",
      "Poser dans la marmite cadrée avec des battons de bois.",
      "Mettre au feu." ,

      "Laisser cuire et verifier au fur et a mesure la cuisson.",
      
      "Servir chaud."
    ],
    duree: "1h minutes",
    difficulte: "Moyen"
  ),

  Recette(
    titre: "Gonre",
    description: "Plat très nourrissant et énergétique.",
    image: "assets/categories/plats/gonre.jpg",
    ingredients: [
      "haricot",
      "Eau",
      "Feuille verte d'oignon",
      "percil",
      "Oil",
      "Potace"

    ],
    etapes: [
      "Ecraser les grais de l'haricot.",
      "Ajouter les feuilles d'oignon,de percil et l'ail ecrasés sur la pate de l'haricot.",
      "Mettre legerement de l'eau.",
      "Mettre la potace aussi legerement.",
      "Bien melangé et mettre  dans  des sachets .",
      "Mettre au feu et surveiller la cuisson.",
      "Servir chaud."

    ],
    duree: "1h minutes",
    difficulte: "Moyen"
  ),

  Recette(
    titre: "Poulet braisé",
    description: "Le poulet braisé est un incontournable des repas festifs. Mariné aux épices locales, il est grillé au feu de bois ou au four pour une saveur fumée et intense.",
    image: "assets/categories/plats/poulets.jpg",
    ingredients: [
      "Poulet entier",
      "Ail",
      "Oignon",
      "Huile",
      "Sel,poivre,piment"
    ],
    etapes: [
      "Nettoyer et découper le poulet.",
      "Mariner avec ail, oignons, sel, poivre et piment.",
      "Laisser reposer 30 minutes.",
      "Faire griller au feu de bois ou au four.",
      "Servir chaud avec des légumes."
    ],
    duree: "1h minutes",
    difficulte: "Moyen"
  ),

  Recette(
    titre: "Riz au soumbala",
    description: "Le riz au soumbala est un plat typique qui met en valeur le soumbala, condiment traditionnel à base de graines de néré fermentées, au goût puissant et unique.",
    image: "assets/categories/plats/rizsoubala.jpg",
    ingredients: [
      "Riz",
      "Soumbala",
      "Eau",
      "Tomates",
      "Oignons",
      "Huile",
      "Sel,piment,poivre",
      "Arome Maggi",
    ],
    etapes: [
      " Couper les tomates , oignon et les mettent dans l’huile au feu.",
      "Ajouter le soumbala et un peu d’eau.",
      "Incorporer le riz lavé.",
      "Laisser cuire à feu doux jusqu’à absorption.",
      "Servir"
    ],
    duree: "1h 30 minutes",
    difficulte: "Moyen"
  ),

  Recette(
      titre: "Souma (Pois de terre)",
      description: "Le pois de terre est une graine traditionnelle cultivée en Afrique de l’Ouest. On le prépare en sauce, en bouillie ou simplement bouilli avec du sel. C’est un aliment nourrissant, apprécié pour sa saveur douce et sa richesse nutritionnelle.",
      image: "assets/categories/plats/souma.jpg",
      ingredients: [
        "Pois de terre",
        "Eau",
        "Huile",
        "Sel,"
      ],
      etapes: [
    " Laver les pois de terre."
    "Les mettre dans une casserole avec de l’eau.",
        "Laisser cuire jusqu’à ce qu’ils soient tendres.",
        "Égoutter et ajouter du sel et l'huile.",
        "Servir"
      ],
      duree: "2h ",
      difficulte: "Moyen"
  ),


];

// Desserts
final desserts = [
  Recette(
    titre: "Mangue",
    description: "Dessert simple et nutritif.",
    image: "assets/categories/desserts/mangue.jpg",
    ingredients: ["2 mangues bien mûres", "1 citron vert", "Quelques feuilles de menthe"],
    etapes: [
      "Éplucher et couper les mangues en dés.",
      "Presser le citron vert et arroser les mangues.",
      "Ajouter la menthe ciselée.",
      "Servir frais."
    ],
    duree: "5 minutes",
    difficulte: "Facile"
  ),
  Recette(
    titre: "Banane",
    description: "Dessert tendre et nourrissant.",
    image: "assets/categories/desserts/banane.webp",
    ingredients: ["Bananes mûres", "Miel", "Cannelle"],
    etapes: [
      "Éplucher les bananes.",
      "Couper en rondelles.",
      "Servir."
    ],
   duree: "5 minutes",
    difficulte: "Facile"

  ),


  Recette(
      titre: "Orange",
      description: "Dessert tendre et nourrissant.",
      image: "assets/categories/desserts/orange.jpg",
      ingredients: ["Bananes mûres", "Miel", "Cannelle"],
      etapes: [
        "Éplucher les bananes.",
        "Couper en rondelles.",
        "Servir."
      ],
      duree: "5 minutes",
      difficulte: "Facile"

  ),

  Recette(
    titre: "Koura Koura",
    description: "Le Koura Koura est une gourmandise croquante à base d’arachides grillées et caramélisées, très populaire au Burkina Faso.",
    image: "assets/categories/desserts/koura.jpg",
    ingredients: [
      "Arachides grillés et décortiqués",
      "Sucre",
      "Sel"
      "Des gouttes d'eau"
    ],



    etapes: [
      "Faire griller les arachides si elles ne le sont pas déjà,"
          " puis les concasser grossièrement.",
      "Dans une casserole, mettre le sucre avec un peu d’eau et"
          " laisser caraméliser à feu doux.",
      "Ajouter les arachides et"
          " bien mélanger pour les enrober de caramel.",
      "Verser le mélange sur une surface huilée ou du papier cuisson.",
      "Étaler rapidement et découper en morceaux avant que ça ne durcisse. ",
      "Laisser refroidir : tu obtiens des morceaux croquants de Koura Koura."

    ],
    duree: "1h 45 minutes",
    difficulte: "Moyen"
  ),

  Recette(
    titre: "Samsa",
    description: "Dessert tendre et nourrissant.",
    image: "assets/categories/desserts/samsa.jpg",
    ingredients: ["Bananes mûres", "Miel", "Cannelle"],
    etapes: [
      "Éplucher les bananes.",
      "Couper en rondelles.",
      "Arroser de miel et saupoudrer de cannelle.",
      "Servir."
    ],
    duree: "45 minutes",
    difficulte: "Facile"
  ),
];

// Boissons
final boissons = [
  Recette(
    titre: "Bissap",
    description: "Boisson traditionnelle à base de fleurs d’hibiscus.",
    image: "assets/categories/boissons/bissap.jpg",
    ingredients: ["Fleurs d’hibiscus séchées", "Sucre", "Eau", "Menthe"],
    etapes: [
      "Faire bouillir les fleurs d’hibiscus.",
      "Filtrer et ajouter le sucre.",
      "Ajouter les menthe",
      "Laisser refroidir.",
      "Servir frais ."
    ],
    duree: "45 minutes",
    difficulte: "Facile"
  ),
  Recette(
    titre: "Zoom Koom",
    description: "Boisson traditionnelle à base de mil.",
    image: "assets/categories/boissons/zoom.jpg",
    ingredients: [
      "farine de mil",
      "Eau",
      "Sucre",
      "Citron",
     ],
    etapes: [
      "Mélanger la farine de mil avec un peu d’eau pour obtenir une pâte.",
      "Diluer dans le reste de l’eau et porter à ébullition.",
      "Laisser refroidir, puis ajouter le jus de citron, le sucre et le gingembre râpé.",
      "Servir bien frais.",
    ],
   duree: "1h",
    difficulte: "Facile"
  ),

  Recette(
    titre: "Dolo",
    description: "Bière traditionnelle très populaire au Burkina Faso fait à base de sorgho ou de mil.",
    image: "assets/categories/boissons/dolo.jpg",
    ingredients: [
      "de grains de sorgho/mil",
      "Eau",
      "Levain naturel (pour la fermentation)"
    ],
    etapes: [
      "Faire germer les grains de sorgo pendant 2 à 3 jours",
      "Sécher puis moudre les grains germés pour obtenir une farine",
      "Mélanger avec de l’eau et cuire pour obtenir une bouillie",
      "Laisser refroidir et ajouter le levain ou les feuilles de néré",
      "Laisser fermenter 24 à 48 heures",
      "Filtrer et servir"
    ],
    duree: "3-4jours",
    difficulte: "Moyen"

  ),
  Recette(
    titre: "Jus de tamarin",
    description: "Boisson rafraîchissante faite à partir de la pulpe du fruit de tamarin.",
    image: "assets/categories/boissons/just.jpg",
    ingredients: [
      "pulpe de tamarin",
      "Eau",
      "Sucre"
    ],
    etapes: [
      "Faire tremper la pulpe de tamarin dans l’eau chaude",
      "Écraser pour bien diluer, puis filtrer",
      "Ajouter le sucre",
      "Servir frais."
    ],
    duree: "45 minutes",
    difficulte: "Facile"
  ),

  Recette(
    titre: "Horchata",
    description: "Boisson rafraîchissante à base de riz.",
    image: "assets/categories/boissons/orchata.jpg",
    ingredients: [ "prendre de riz blanc",
      " de l'eau",
      "   du sucre",
      " bâton de cannelle",
      "cuillère à café de vanille (optionnel)"
    ],
    etapes: [ "Faire tremper le riz et la cannelle dans l’eau pendant 4 heures",
      "Mixer le tout jusqu’à obtenir une texture lisse",
      "Filtrer pour enlever les résidus",
      "Ajouter le sucre et la vanille",
      "Servir avec des glaçons" ],
    duree: "3 jours",
    difficulte: "Moyen"
  ),
];


final List<Recette> favoris = [];
