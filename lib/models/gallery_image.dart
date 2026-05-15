// lib/models/gallery_image.dart

class GalleryImage {
  final String id;
  final String url;        // network or asset path
  final bool isNetwork;
  final String title;
  final String subtitle;
  final String category;
  final String photographer;

  const GalleryImage({
    required this.id,
    required this.url,
    this.isNetwork = true,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.photographer,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is GalleryImage && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
