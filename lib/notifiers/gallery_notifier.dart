// lib/notifiers/gallery_notifier.dart

import 'package:flutter/foundation.dart';
import '../models/gallery_image.dart';
import '../data/gallery_data.dart';

enum ViewMode { grid, swiper }

class GalleryNotifier extends ChangeNotifier {
  GalleryNotifier._();
  static final GalleryNotifier instance = GalleryNotifier._();

  String _selectedCategory = 'All';
  ViewMode _viewMode = ViewMode.grid;
  int _currentSwiperIndex = 0;
  final Set<String> _favorites = {};

  String get selectedCategory => _selectedCategory;
  ViewMode get viewMode => _viewMode;
  int get currentSwiperIndex => _currentSwiperIndex;

  List<GalleryImage> get filteredImages {
    if (_selectedCategory == 'All') return kGalleryImages;
    return kGalleryImages.where((img) => img.category == _selectedCategory).toList();
  }

  bool isFavorite(String id) => _favorites.contains(id);
  int get favoritesCount => _favorites.length;

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _currentSwiperIndex = 0;
    notifyListeners();
  }

  void setViewMode(ViewMode mode) {
    if (_viewMode == mode) return;
    _viewMode = mode;
    notifyListeners();
  }

  void setSwiperIndex(int index) {
    if (_currentSwiperIndex == index) return;
    _currentSwiperIndex = index;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }
}
