// lib/widgets/grid_view_widget.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../notifiers/gallery_notifier.dart';
import '../theme/app_theme.dart';
import 'gallery_image_widget.dart';
import '../screens/detail_screen.dart';

class GalleryGridView extends StatelessWidget {
  const GalleryGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: GalleryNotifier.instance,
      builder: (context, _) {
        final images = GalleryNotifier.instance.filteredImages;

        if (images.isEmpty) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'No images',
                style: TextStyle(color: AppColors.textSecond),
              ),
            ),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final img = images[index];
              // First item spans full width (featured)
              return RepaintBoundary(
                child: _GridTile(
                  key: ValueKey(img.id),
                  image: img,
                  index: index,
                  // onTap: () => DetailScreen.push(context, img, index),
                ),
              );
            }, childCount: images.length),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
          ),
        );
      },
    );
  }
}

class _GridTile extends StatelessWidget {
  const _GridTile({
    super.key,
    required this.image,
    required this.index,
    // required this.onTap,
  });

  final dynamic image;
  final int index;
  // final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              GalleryImageWidget(url: image.url),
              // Gradient overlay
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 90,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xCC000000)],
                    ),
                  ),
                ),
              ),
              // Info
              Positioned(
                bottom: 10,
                left: 10,
                right: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      image.title,
                      style: GoogleFonts.cormorant(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    _CategoryBadge(label: image.category),
                  ],
                ),
              ),
              // Favorite
              Positioned(
                top: 8,
                right: 8,
                child: _FavoriteButton(id: image.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.goldGlow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.cormorant(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.gold,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ListenableBuilder(
        listenable: GalleryNotifier.instance,
        builder: (_, _) {
          final isFav = GalleryNotifier.instance.isFavorite(id);
          return GestureDetector(
            onTap: () => GalleryNotifier.instance.toggleFavorite(id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isFav
                    ? AppColors.heart.withValues(alpha: 0.2)
                    : Colors.black38,
                border: Border.all(
                  color: isFav ? AppColors.heart : Colors.white24,
                ),
              ),
              child: Icon(
                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                size: 14,
                color: isFav ? AppColors.heart : Colors.white70,
              ),
            ),
          );
        },
      ),
    );
  }
}
