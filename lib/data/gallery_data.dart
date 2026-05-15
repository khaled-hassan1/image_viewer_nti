// lib/data/gallery_data.dart

import '../models/gallery_image.dart';

// Using Unsplash Source API — static, no API key needed, works offline-style via cache.
// In a real app these would be local asset files bundled with the app.
const List<GalleryImage> kGalleryImages = [
  // — Nature —
  GalleryImage(
    id: '1',
    url: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
    title: 'Alpine Serenity',
    subtitle: 'Snow-capped peaks at golden hour',
    category: 'Nature',
    photographer: 'Samantha Fortney',
  ),
  GalleryImage(
    id: '2',
    url: 'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=800&q=80',
    title: 'Emerald Valley',
    subtitle: 'Lush green hills under a soft sky',
    category: 'Nature',
    photographer: 'Tomas Jasovsky',
  ),
  GalleryImage(
    id: '3',
    url: 'https://images.unsplash.com/photo-1518495973542-4542c06a5843?w=800&q=80',
    title: 'Forest Light',
    subtitle: 'Sunbeams through ancient trees',
    category: 'Nature',
    photographer: 'Jeremy Bishop',
  ),
  GalleryImage(
    id: '4',
    url: 'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?w=800&q=80',
    title: 'Lake Mirror',
    subtitle: 'Perfect reflection at dawn',
    category: 'Nature',
    photographer: 'Luca Bravo',
  ),
  // — Architecture —
  GalleryImage(
    id: '5',
    url: 'https://images.unsplash.com/photo-1486325212027-8081e485255e?w=800&q=80',
    title: 'Glass & Steel',
    subtitle: 'Modern tower against blue sky',
    category: 'Architecture',
    photographer: 'Dan Roizer',
  ),
  GalleryImage(
    id: '6',
    url: 'https://images.unsplash.com/photo-1499092346589-b9b6be3e94b2?w=800&q=80',
    title: 'Neon City',
    subtitle: 'Urban skyline at midnight',
    category: 'Architecture',
    photographer: 'Denys Nevozhai',
  ),
  GalleryImage(
    id: '7',
    url: 'https://images.unsplash.com/photo-1444723121867-7a241cacace9?w=800&q=80',
    title: 'Ancient Arches',
    subtitle: 'Stone doorways of another era',
    category: 'Architecture',
    photographer: 'Pedro Lastra',
  ),
  // — Ocean —
  GalleryImage(
    id: '8',
    url: 'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?w=800&q=80',
    title: 'Wave Break',
    subtitle: 'Power and grace in motion',
    category: 'Ocean',
    photographer: 'Silas Baisch',
  ),
  GalleryImage(
    id: '9',
    url: 'https://images.unsplash.com/photo-1439405326854-014607f694d7?w=800&q=80',
    title: 'Coastal Calm',
    subtitle: 'Turquoise tides at low sun',
    category: 'Ocean',
    photographer: 'Sebastian Voortman',
  ),
  GalleryImage(
    id: '10',
    url: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
    title: 'Shoreline',
    subtitle: 'Where the sky meets the sea',
    category: 'Ocean',
    photographer: 'Sean Oulashin',
  ),
  // — Minimal —
  GalleryImage(
    id: '11',
    url: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&q=80',
    title: 'Negative Space',
    subtitle: 'Less is everything',
    category: 'Minimal',
    photographer: 'Oleg Laptev',
  ),
  GalleryImage(
    id: '12',
    url: 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=800&q=80',
    title: 'Geometry',
    subtitle: 'Shadows and pure form',
    category: 'Minimal',
    photographer: 'Ries Bosch',
  ),
];

const List<String> kCategories = ['All', 'Nature', 'Architecture', 'Ocean', 'Minimal'];
