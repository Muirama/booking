import '../models/service.dart';

final List<Service> services = [
  // --- Beauté ---
  Service(
    id: '1',
    name: 'Coiffure',
    description: 'Service de coiffure professionnel pour hommes et femmes.',
    imageUrl: 'assets/images/coiffure.jpg',
    offers: [
      {"title": "Coupe simple", "price": 10, "duration": 30},
      {"title": "Coupe + shampooing", "price": 20, "duration": 60},
    ],
    category: "Beauté",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '2',
    name: 'Massage',
    description: 'Massage relaxant pour détendre le corps et l’esprit.',
    imageUrl: 'assets/images/massage.jpg',
    offers: [
      {"title": "Massage relax", "price": 25, "duration": 45},
      {"title": "Massage complet", "price": 40, "duration": 60},
    ],
    category: "Beauté",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '3',
    name: 'Manucure',
    description: 'Soins des mains et pose de vernis professionnels.',
    imageUrl: 'assets/images/manucure.jpg',
    offers: [
      {"title": "Manucure simple", "price": 15, "duration": 30},
      {"title": "Manucure + vernis", "price": 25, "duration": 45},
    ],
    category: "Beauté",
    rating: 0.0,
    ratingCount: 0,
  ),

  // --- Santé ---
  Service(
    id: '4',
    name: 'Consultation médicale',
    description: 'Rendez-vous avec un médecin généraliste ou spécialiste.',
    imageUrl: 'assets/images/consultation.jpg',
    offers: [
      {"title": "Consultation générale", "price": 30, "duration": 30},
      {"title": "Consultation spécialiste", "price": 50, "duration": 45},
    ],
    category: "Santé",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '5',
    name: 'Dentiste',
    description: 'Soins dentaires et hygiène bucco-dentaire.',
    imageUrl: 'assets/images/dentiste.jpg',
    offers: [
      {"title": "Détartrage", "price": 40, "duration": 45},
      {"title": "Consultation complète", "price": 60, "duration": 60},
    ],
    category: "Santé",
    rating: 0.0,
    ratingCount: 0,
  ),

  // --- Sport ---
  Service(
    id: '6',
    name: 'Cours de Yoga',
    description: 'Séances de yoga pour améliorer la souplesse et la détente.',
    imageUrl: 'assets/images/yoga.jpg',
    offers: [
      {"title": "Séance découverte", "price": 15, "duration": 45},
      {"title": "Cours complet", "price": 30, "duration": 60},
    ],
    category: "Sport",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '7',
    name: 'Coach personnel',
    description: 'Programme personnalisé de remise en forme avec un coach.',
    imageUrl: 'assets/images/coach.jpg',
    offers: [
      {"title": "Séance individuelle", "price": 40, "duration": 60},
      {"title": "Pack 5 séances", "price": 180, "duration": 300},
    ],
    category: "Sport",
    rating: 0.0,
    ratingCount: 0,
  ),

  // --- Maison ---
  Service(
    id: '8',
    name: 'Ménage',
    description: 'Service de nettoyage professionnel pour votre maison.',
    imageUrl: 'assets/images/menage.jpg',
    offers: [
      {"title": "Nettoyage 2h", "price": 25, "duration": 120},
      {"title": "Nettoyage complet", "price": 50, "duration": 240},
    ],
    category: "Maison",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '9',
    name: 'Plomberie',
    description: 'Dépannage et installation de plomberie.',
    imageUrl: 'assets/images/plomberie.jpg',
    offers: [
      {"title": "Réparation fuite", "price": 35, "duration": 60},
      {"title": "Installation lavabo", "price": 70, "duration": 120},
    ],
    category: "Maison",
    rating: 0.0,
    ratingCount: 0,
  ),

  // --- Auto ---
  Service(
    id: '10',
    name: 'Lavage Auto',
    description: 'Nettoyage intérieur et extérieur de votre véhicule.',
    imageUrl: 'assets/images/lavage.jpg',
    offers: [
      {"title": "Lavage extérieur", "price": 15, "duration": 30},
      {"title": "Lavage complet", "price": 30, "duration": 60},
    ],
    category: "Auto",
    rating: 0.0,
    ratingCount: 0,
  ),
  Service(
    id: '11',
    name: 'Réparation Auto',
    description: 'Entretien et réparation mécanique de véhicules.',
    imageUrl: 'assets/images/garage.jpg',
    offers: [
      {"title": "Révision complète", "price": 100, "duration": 180},
      {"title": "Diagnostic rapide", "price": 30, "duration": 30},
    ],
    category: "Auto",
    rating: 0.0,
    ratingCount: 0,
  ),
];
