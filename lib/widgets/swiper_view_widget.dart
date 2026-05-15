// lib/widgets/swiper_view_widget.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../notifiers/gallery_notifier.dart';
import '../theme/app_theme.dart';
import 'gallery_image_widget.dart';
import '../screens/detail_screen.dart';

class SwiperView extends StatefulWidget {
  const SwiperView({super.key});

  @override
  State<SwiperView> createState() => _SwiperViewState();
}

class _SwiperViewState extends State<SwiperView> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.88);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ListenableBuilder(
        listenable: GalleryNotifier.instance,
        builder: (context, _) {
          final images = GalleryNotifier.instance.filteredImages;
          final currentIndex = GalleryNotifier.instance.currentSwiperIndex;

          if (images.isEmpty) {
            return const Center(
              child: Text(
                'No images',
                style: TextStyle(color: AppColors.textSecond),
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: images.length,
                  onPageChanged: GalleryNotifier.instance.setSwiperIndex,
                  itemBuilder: (context, index) {
                    return RepaintBoundary(
                      key: ValueKey(images[index].id),
                      child: _SwiperCard(
                        image: images[index],
                        isActive: index == currentIndex,
                        onTap: () =>
                            DetailScreen.push(context, images[index], index),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              SmoothPageIndicator(
                controller: _controller,
                count: images.length,
                effect: WormEffect(
                  dotWidth: 6,
                  dotHeight: 6,
                  spacing: 6,
                  activeDotColor: AppColors.gold,
                  dotColor: AppColors.border,
                ),
              ),
              const SizedBox(height: 16),
              _SwiperInfo(images: images, currentIndex: currentIndex),
              const SizedBox(height: 100),
            ],
          );
        },
      ),
    );
  }
}

class _SwiperCard extends StatelessWidget {
  const _SwiperCard({
    required this.image,
    required this.isActive,
    required this.onTap,
  });

  final dynamic image;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: isActive ? 0 : 20),
      child: GestureDetector(
        // onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isActive
                  ? AppColors.gold.withValues(alpha: 0.4)
                  : AppColors.border,
              width: isActive ? 1.5 : 0.5,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppColors.goldGlow,
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(27),
            child: Stack(
              fit: StackFit.expand,
              children: [
                GalleryImageWidget(url: image.url),
                // Top fade
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 80,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x88000000), Colors.transparent],
                      ),
                    ),
                  ),
                ),
                // Top right favorite
                Positioned(
                  top: 14,
                  right: 14,
                  child: _SwiperFavBtn(id: image.id),
                ),
                // Tap hint
                if (isActive)
                  const Positioned(top: 14, left: 14, child: _TapHint()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TapHint extends StatelessWidget {
  const _TapHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.touch_app_rounded, size: 12, color: Colors.white70),
          const SizedBox(width: 4),
          Text(
            'Tap to expand',
            style: GoogleFonts.cormorant(fontSize: 11, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _SwiperFavBtn extends StatelessWidget {
  const _SwiperFavBtn({required this.id});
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
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isFav
                    ? AppColors.heart.withValues(alpha: 0.2)
                    : Colors.black45,
                border: Border.all(
                  color: isFav ? AppColors.heart : Colors.white24,
                ),
              ),
              child: Icon(
                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                size: 18,
                color: isFav ? AppColors.heart : Colors.white70,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SwiperInfo extends StatelessWidget {
  const _SwiperInfo({required this.images, required this.currentIndex});
  final List<dynamic> images;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();
    final img = images[currentIndex < images.length ? currentIndex : 0];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  img.title,
                  style: GoogleFonts.cormorant(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  img.subtitle,
                  style: GoogleFonts.cormorant(
                    fontSize: 14,
                    color: AppColors.textSecond,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.camera_alt_outlined,
                      size: 12,
                      color: AppColors.goldDim,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      img.photographer,
                      style: GoogleFonts.cormorant(
                        fontSize: 12,
                        color: AppColors.goldDim,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '${currentIndex + 1} / ${images.length}',
            style: GoogleFonts.cormorant(
              fontSize: 13,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
