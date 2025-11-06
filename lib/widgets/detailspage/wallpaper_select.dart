import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_model.dart';
import 'package:wallpaperapp/model/wallpaper_preview_model.dart';
import 'package:wallpaperapp/widgets/detailspage/customize_category.dart';

class WallpaperSelect extends StatelessWidget {
  final WallpaperModel wallpaper;
  final Function(WallpaperPreviewModel) onWallpaperSelected;

  const WallpaperSelect({
    super.key,
    required this.wallpaper,
    required this.onWallpaperSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Row(
              children: [
                const Icon(Icons.arrow_back, color: Colors.black),
                Text(
                  'Back to categories',
                  style: TextStyle(color: Colors.grey.shade500),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              wallpaper.title,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontFamily: 'ClashDisplay',
                fontSize: 25,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 30),


            CustomizeCategory(
              categoryTitle: wallpaper.title,
              onWallpaperSelected: onWallpaperSelected,
            ),
          ],
        ),
      ),
    );
  }
}
