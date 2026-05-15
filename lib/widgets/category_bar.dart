// lib/widgets/category_bar.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/gallery_data.dart';
import '../notifiers/gallery_notifier.dart';
import '../theme/app_theme.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ListenableBuilder(
        listenable: GalleryNotifier.instance,
        builder: (_, _) {
          final selected = GalleryNotifier.instance.selectedCategory;
          return SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: kCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = kCategories[i];
                final isSelected = cat == selected;
                return _CategoryChip(
                  label: cat,
                  isSelected: isSelected,
                  onTap: () => GalleryNotifier.instance.setCategory(cat),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : AppColors.surfaceUp,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.gold : AppColors.border,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.goldGlow, blurRadius: 14)]
              : [],
        ),
        child: Text(
          label,
          style: GoogleFonts.cormorant(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: isSelected ? AppColors.background : AppColors.textSecond,
          ),
        ),
      ),
    );
  }
}
