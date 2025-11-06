import 'package:flutter/material.dart';
import 'package:wallpaperapp/widgets/detailspage/wallpaper_grid_view.dart';
import 'package:wallpaperapp/model/wallpaper_preview_model.dart';

class CustomizeCategory extends StatelessWidget {
  final String categoryTitle;
  final Function(WallpaperPreviewModel) onWallpaperSelected;

  const CustomizeCategory({
    super.key,
    required this.categoryTitle,
    required this.onWallpaperSelected,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Filter wallpapers by category
    final categoryWallpapers = wallpaperPreviewList
        .where((w) => w.category == categoryTitle)
        .toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categoryWallpapers.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 280 / 400,
      ),
      itemBuilder: (context, index) {
        final wallpaperItem = categoryWallpapers[index];
        return GestureDetector(
          onTap: () => onWallpaperSelected(wallpaperItem), // ✅ Trigger callback
          child: WallpaperGridView(wallpaper: wallpaperItem),
        );
      },
    );
  }
}
