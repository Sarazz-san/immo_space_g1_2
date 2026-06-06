import '../../../models/property.dart';

const Property mockProperty = Property(
  id: 'villa-lumina',
  title: 'Villa Lumina - Contemporaine & Connectée',
  description: 
      'Nichée sur les hauteurs, cette villa contemporaine d\'architecte offre des prestations haut de gamme exceptionnelles. '
      'Baignée de lumière grâce à ses immenses baies vitrées orientées plein sud, elle combine avec élégance des matériaux nobles comme le béton brut, le chêne massif et le verre. '
      'Son espace de vie ouvert de 80 m² s\'articule autour d\'une cheminée suspendue et s\'ouvre directement sur une terrasse en teck avec piscine à débordement. '
      'L\'application intègre une visite immersive complète et la possibilité de tester l\'implantation de mobilier en réalité augmentée avant acquisition.',
  price: 1250000.0,
  surface: 245.0,
  bedrooms: 4,
  bathrooms: 3,
  roomsCount: 6,
  imageUrl: 'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200&auto=format&fit=crop&q=80',
  location: 'Bordeaux, France',
  features: [
    'Piscine à débordement',
    'Domotique intégrée',
    'Classe Énergétique DPE : A',
    'Double garage fermé',
    'Chauffage au sol par PAC',
    'Cuisine équipée haut de gamme',
    'Terrasse en teck de 110 m²',
    'Terrain paysagé de 1500 m²',
  ],
  rooms: [
    Room(
      id: 'room-salon',
      name: 'Grand Salon & Séjour',
      imageUrl: 'https://images.unsplash.com/photo-1618219908412-a29a1bb7b86e?w=800&auto=format&fit=crop&q=80',
      panoramaUrl: 'https://images.unsplash.com/photo-1557971370-e7298ee473fb?w=1600&auto=format&fit=crop',
      description: 'Espace de vie lumineux de 80 m² avec cheminée suspendue et vue panoramique sur la piscine.',
    ),
    Room(
      id: 'room-cuisine',
      name: 'Cuisine Américaine',
      imageUrl: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=800&auto=format&fit=crop&q=80',
      panoramaUrl: 'https://images.unsplash.com/photo-1556912173-3bb406ef7e77?w=1600&auto=format&fit=crop',
      description: 'Cuisine équipée moderne avec îlot central en quartz noir et électroménager haut de gamme.',
    ),
    Room(
      id: 'room-chambre',
      name: 'Suite Parentale',
      imageUrl: 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=800&auto=format&fit=crop&q=80',
      panoramaUrl: 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?w=1600&auto=format&fit=crop',
      description: 'Chambre principale de 28 m² avec dressing sur mesure, salle d\'eau attenante et accès terrasse.',
    ),
    Room(
      id: 'room-sdb',
      name: 'Salle de Bain Principale',
      imageUrl: 'https://images.unsplash.com/photo-1552321554-5fecd8c78505?w=800&auto=format&fit=crop&q=80',
      panoramaUrl: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=1600&auto=format&fit=crop',
      description: 'Salle de bain avec baignoire îlot en résine, double vasque et douche à l\'italienne.',
    ),
    Room(
      id: 'room-terrasse',
      name: 'Terrasse & Piscine',
      imageUrl: 'https://images.unsplash.com/photo-1533090161767-e6ffed986c88?w=800&auto=format&fit=crop&q=80',
      panoramaUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1600&auto=format&fit=crop',
      description: 'Espace extérieur de détente exposé plein sud avec salon de jardin et piscine chauffée.',
    ),
  ],
);
