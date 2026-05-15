// lib/screens/detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/gallery_image.dart';
import '../notifiers/gallery_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/gallery_image_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.image, required this.heroTag});

  final GalleryImage image;
  final String heroTag;

  static Future<void> push(
    BuildContext context,
    GalleryImage image,
    int index,
  ) {
    return Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, anim, _) =>
            DetailScreen(image: image, heroTag: 'gallery_${image.id}'),
        transitionDuration: const Duration(milliseconds: 400),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (_, anim, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: anim, curve: Curves.easeInOut),
          child: child,
        ),
      ),
    );
  }

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _infoCtrl;
  late final Animation<double> _infoAnim;
  bool _showInfo = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _infoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: 1,
    );
    _infoAnim = CurvedAnimation(parent: _infoCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _infoCtrl.dispose();
    super.dispose();
  }

  void _toggleInfo() {
    _showInfo = !_showInfo;
    _showInfo ? _infoCtrl.forward() : _infoCtrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Full-screen image
          InteractiveViewer(child: GalleryImageWidget(url: widget.image.url)),

          // Top bar
          FadeTransition(
            opacity: _infoAnim,
            child: _TopBar(image: widget.image),
          ),

          // Bottom info
          FadeTransition(
            opacity: _infoAnim,
            child: _BottomInfo(image: widget.image),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.image});
  final GalleryImage image;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.paddingOf(context).top + 8,
          left: 16,
          right: 16,
          bottom: 16,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xAA000000), Colors.transparent],
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black45,
                  border: Border.all(color: Colors.white12),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const Spacer(),
            // Category badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.goldGlow,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                image.category,
                style: GoogleFonts.cormorant(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Favorite
            RepaintBoundary(
              child: ListenableBuilder(
                listenable: GalleryNotifier.instance,
                builder: (_, _) {
                  final isFav = GalleryNotifier.instance.isFavorite(image.id);
                  return GestureDetector(
                    onTap: () =>
                        GalleryNotifier.instance.toggleFavorite(image.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isFav
                            ? AppColors.heart.withValues(alpha: 0.2)
                            : Colors.black45,
                        border: Border.all(
                          color: isFav ? AppColors.heart : Colors.white12,
                        ),
                      ),
                      child: Icon(
                        isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 18,
                        color: isFav ? AppColors.heart : Colors.white,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomInfo extends StatelessWidget {
  const _BottomInfo({required this.image});
  final GalleryImage image;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.paddingOf(context).bottom + 24,
          left: 24,
          right: 24,
          top: 32,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Color(0xDD000000), Colors.transparent],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              image.title,
              style: GoogleFonts.cormorant(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              image.subtitle,
              style: GoogleFonts.cormorant(
                fontSize: 16,
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.goldGlow,
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    size: 14,
                    color: AppColors.gold,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  image.photographer,
                  style: GoogleFonts.cormorant(
                    fontSize: 14,
                    color: AppColors.gold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  'Pinch to zoom',
                  style: GoogleFonts.cormorant(
                    fontSize: 12,
                    color: Colors.white38,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
