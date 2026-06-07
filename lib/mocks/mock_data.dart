import '../models/furniture.dart';
import '../models/property.dart';

const List<Furniture> mockFurniture = [
  Furniture(
    id: 'fauteuil-lounge',
    name: 'Fauteuil Lounge',
    category: 'Fauteuils',
    price: '349 €',
    imageUrl: 'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=400',
  ),
  Furniture(
    id: 'fauteuil-velours',
    name: 'Fauteuil Velours Bleu',
    category: 'Fauteuils',
    price: '429 €',
    imageUrl: 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
  ),
  Furniture(
    id: 'table-chene',
    name: 'Table en Chêne',
    category: 'Tables',
    price: '599 €',
    imageUrl: 'https://images.unsplash.com/photo-1577140917170-285929fb55b7?w=400',
  ),
  Furniture(
    id: 'table-marbre',
    name: 'Table Basse Marbre',
    category: 'Tables',
    price: '389 €',
    imageUrl: 'https://images.unsplash.com/photo-1532372320572-cda25653a26d?w=400',
  ),
  Furniture(
    id: 'suspension-metal',
    name: 'Suspension Métal',
    category: 'Luminaires',
    price: '129 €',
    imageUrl: 'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=400',
  ),
  Furniture(
    id: 'lampe-design',
    name: 'Lampe Design Arc',
    category: 'Luminaires',
    price: '199 €',
    imageUrl: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400',
  ),
  Furniture(
    id: 'vase-ceramique',
    name: 'Vase Céramique',
    category: 'Décoration',
    price: '49 €',
    imageUrl: 'https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=400',
  ),
  Furniture(
    id: 'miroir-mural',
    name: 'Miroir Mural Rond',
    category: 'Décoration',
    price: '89 €',
    imageUrl: 'https://images.unsplash.com/photo-1618220179428-22790b461013?w=400',
  ),
];

const List<Property> mockProperties = [
  Property(
    id: 'villa-lumina',
    title: 'Villa Lumina - Contemporaine & Connectée',
    description:
        'Nichée sur les hauteurs, cette villa contemporaine d\'architecte de 245 m² offre des prestations haut de gamme exceptionnelles. '
        'Baignée de lumière grâce à ses immenses baies vitrées orientées plein sud, elle s\'ouvre directement sur une terrasse en teck avec piscine à débordement. '
        'L\'application intègre une visite immersive complète et la possibilité de tester l\'implantation de mobilier en réalité augmentée.',
    price: 1250000.0,
    surface: 245.0,
    bedrooms: 4,
    bathrooms: 3,
    roomsCount: 6,
    imageUrl: 'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800&auto=format&fit=crop&q=80',
    location: 'Bordeaux',
    type: 'Maison',
    features: [
      'Piscine à débordement',
      'Domotique intégrée',
      'DPE : A',
      'Double garage',
      'Terrasse de 110 m²',
    ],
    rooms: [
      Room(
        id: 'room-salon',
        name: 'Grand Salon & Séjour',
        imageUrl: 'https://images.unsplash.com/photo-1618219908412-a29a1bb7b86e?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1557971370-e7298ee473fb?w=1600&auto=format&fit=crop',
        description: 'Espace de vie lumineux de 80 m² avec cheminée suspendue et vue panoramique.',
      ),
      Room(
        id: 'room-cuisine',
        name: 'Cuisine Américaine',
        imageUrl: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1556912173-3bb406ef7e77?w=1600&auto=format&fit=crop',
        description: 'Cuisine équipée moderne avec îlot central en quartz noir.',
      ),
      Room(
        id: 'room-chambre',
        name: 'Suite Parentale',
        imageUrl: 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?w=1600&auto=format&fit=crop',
        description: 'Chambre principale de 28 m² avec dressing et salle d\'eau attenante.',
      ),
    ],
  ),
  Property(
    id: 'penthouse-bellevue',
    title: 'Penthouse Bellevue - Toit-Terrasse & Panorama',
    description:
        'Situé au dernier étage d\'une résidence moderne sécurisée, ce penthouse de 135 m² offre un toit-terrasse privatif de 80 m² '
        'avec jacuzzi et vue panoramique à 360° sur la ville. Finitions soignées, grand séjour avec cuisine ouverte haut de gamme, '
        'et 3 chambres confortables dont une suite parentale avec dressing.',
    price: 890000.0,
    surface: 135.0,
    bedrooms: 3,
    bathrooms: 2,
    roomsCount: 4,
    imageUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800&auto=format&fit=crop&q=80',
    location: 'Lyon',
    type: 'Appartement',
    features: [
      'Toit-terrasse privatif',
      'Jacuzzi extérieur',
      'DPE : B',
      'Climatisation réversible',
      'Cave et parking sous-sol',
    ],
    rooms: [
      Room(
        id: 'ph-salon',
        name: 'Séjour Panoramique',
        imageUrl: 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1600&auto=format&fit=crop',
        description: 'Séjour ouvrant directement sur la terrasse panoramique par de grandes baies.',
      ),
      Room(
        id: 'ph-terrasse',
        name: 'Toit-Terrasse & Spa',
        imageUrl: 'https://images.unsplash.com/photo-1533090161767-e6ffed986c88?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1533090161767-e6ffed986c88?w=1600&auto=format&fit=crop',
        description: 'Terrasse suspendue avec jacuzzi et espace salon d\'extérieur.',
      ),
    ],
  ),
  Property(
    id: 'loft-atelier',
    title: 'Loft Industriel - Ancien Atelier Réhabilité',
    description:
        'Au cœur d\'un quartier branché, cet ancien atelier d\'imprimerie a été entièrement réhabilité en un loft spectaculaire '
        'de 180 m². Il présente de magnifiques volumes sous verrière avec une hauteur sous plafond de 5 mètres, des structures '
        'métalliques d\'époque conservées, et un parquet en chêne patiné.',
    price: 650000.0,
    surface: 180.0,
    bedrooms: 2,
    bathrooms: 2,
    roomsCount: 3,
    imageUrl: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800&auto=format&fit=crop&q=80',
    location: 'Paris',
    type: 'Loft',
    features: [
      'Grande verrière d\'époque',
      'Hauteur sous plafond 5m',
      'DPE : C',
      'Espace modulable',
      'Style industriel authentique',
    ],
    rooms: [
      Room(
        id: 'loft-living',
        name: 'Grand Espace Cathédrale',
        imageUrl: 'https://images.unsplash.com/photo-1560448204-61c3600f6820?w=800&auto=format&fit=crop&q=80',
        panoramaUrl: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1600&auto=format&fit=crop',
        description: 'Espace de réception principal baigné de lumière naturelle sous la verrière.',
      ),
    ],
  ),
];
