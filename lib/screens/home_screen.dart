// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../notifiers/gallery_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/category_bar.dart';
import '../widgets/grid_view_widget.dart';
import '../widgets/swiper_view_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Ambient glow top-right
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.gold.withValues(alpha: 0.07),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          ListenableBuilder(
            listenable: GalleryNotifier.instance,
            builder: (context, _) {
              final mode = GalleryNotifier.instance.viewMode;
              return mode == ViewMode.grid ? _GridLayout() : _SwiperLayout();
            },
          ),
        ],
      ),
    );
  }
}

// ─── Grid layout (CustomScrollView) ─────────────────────────
class _GridLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top + 8,
            ),
            child: const _AppBar(),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        const SliverToBoxAdapter(child: CategoryBar()),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
        const GalleryGridView(),
      ],
    );
  }
}

// ─── Swiper layout ───────────────────────────────────────────
class _SwiperLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.paddingOf(context).top + 8),
        const _AppBar(),
        const SizedBox(height: 12),
        const CategoryBar(),
        const SizedBox(height: 16),
        const Expanded(child: SwiperView()),
      ],
    );
  }
}

// ─── Shared app bar ──────────────────────────────────────────
class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discover',
                style: GoogleFonts.cormorant(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  height: 1,
                ),
              ),
              Text(
                'Curated visuals',
                style: GoogleFonts.cormorant(
                  fontSize: 14,
                  color: AppColors.textSecond,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Favorites count badge
          RepaintBoundary(
            child: ListenableBuilder(
              listenable: GalleryNotifier.instance,
              builder: (_, _) {
                final count = GalleryNotifier.instance.favoritesCount;
                return count == 0
                    ? const SizedBox.shrink()
                    : Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: AppColors.heart.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.heart.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.favorite_rounded,
                              size: 12,
                              color: AppColors.heart,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$count',
                              style: GoogleFonts.cormorant(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.heart,
                              ),
                            ),
                          ],
                        ),
                      );
              },
            ),
          ),
          // View toggle
          const _ViewToggle(),
        ],
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle();

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ListenableBuilder(
        listenable: GalleryNotifier.instance,
        builder: (_, _) {
          final mode = GalleryNotifier.instance.viewMode;
          return Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceUp,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                _ToggleBtn(
                  icon: Icons.grid_view_rounded,
                  isActive: mode == ViewMode.grid,
                  onTap: () =>
                      GalleryNotifier.instance.setViewMode(ViewMode.grid),
                ),
                const SizedBox(width: 4),
                _ToggleBtn(
                  icon: Icons.swipe_rounded,
                  isActive: mode == ViewMode.swiper,
                  onTap: () =>
                      GalleryNotifier.instance.setViewMode(ViewMode.swiper),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ToggleBtn extends StatelessWidget {
  const _ToggleBtn({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: isActive ? AppColors.gold : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isActive ? AppColors.background : AppColors.textSecond,
        ),
      ),
    );
  }
}
