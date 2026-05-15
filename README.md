# Gallery App — Flutter

A high-performance, elegantly designed image gallery with dual view modes (Grid & Swiper), category filtering, favorites, and a full-screen detail viewer.

---

## File Structure

```
lib/
├── main.dart
├── models/
│   └── gallery_image.dart          ← Immutable data model
├── data/
│   └── gallery_data.dart           ← 12 predefined images, 5 categories
├── notifiers/
│   └── gallery_notifier.dart       ← Singleton ChangeNotifier
├── theme/
│   └── app_theme.dart              ← AppColors + ThemeData (Cormorant font)
├── widgets/
│   ├── gallery_image_widget.dart   ← CachedNetworkImage + shimmer loader
│   ├── category_bar.dart           ← Horizontal scrollable category chips
│   ├── grid_view_widget.dart       ← 2-col staggered grid
│   └── swiper_view_widget.dart     ← PageView swiper + dot indicator
└── screens/
    ├── home_screen.dart             ← Main screen + app bar + view toggle
    └── detail_screen.dart           ← Full-screen with InteractiveViewer
```

---

## Architecture

| Concern | Solution |
|---|---|
| State management | `ChangeNotifier` singleton (`GalleryNotifier.instance`) |
| No setState | `ListenableBuilder` / `ValueListenableBuilder` everywhere |
| Performance | `RepaintBoundary` on every independently-updating subtree |
| Image loading | `cached_network_image` — loads once, caches forever |
| Immutability | `GalleryImage` is a `const` data class |
| Navigation | Custom `PageRouteBuilder` fade transition |

---

## Features

- **Grid view** — 2-column masonry-style grid with overlay info
- **Swiper view** — Full-height `PageView` with smooth page indicators and animated scaling
- **Category filter** — All / Nature / Architecture / Ocean / Minimal
- **Detail screen** — `InteractiveViewer` (pinch-to-zoom), tap to toggle UI overlay
- **Favorites** — Heart button persists across views, badge shows count
- **Shimmer loading** — Animated placeholder while images load
- **Gold aesthetic** — Dark luxury theme with `Cormorant` serif font

---

## Getting Started

```bash
flutter pub get
flutter run
```

Requires Flutter 3.10+ / Dart 3.0+.

> **Note:** Images are loaded from Unsplash (network). In production, replace URLs with local asset paths and add them to `assets/images/` + `pubspec.yaml`.
