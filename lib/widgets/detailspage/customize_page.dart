import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_model.dart';
import 'package:wallpaperapp/model/wallpaper_preview_model.dart';
import 'package:wallpaperapp/widgets/detailspage/preview_section.dart';
import 'package:wallpaperapp/widgets/detailspage/wallpaper_select.dart';
import '../../utils/theme/app_theme.dart';

class CustomizePage extends StatefulWidget {
  final WallpaperModel? wallpaper;

  const CustomizePage({super.key, this.wallpaper});

  @override
  State<CustomizePage> createState() => _CustomizePageState();
}

class _CustomizePageState extends State<CustomizePage> {
  WallpaperPreviewModel? selectedWallpaper;


  void onWallpaperSelected(WallpaperPreviewModel wallpaper) {
    setState(() {
      selectedWallpaper = wallpaper;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 800;

        if (isWide) {
          return Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  color: AppTheme.bg,
                  child: WallpaperSelect(
                    wallpaper: widget.wallpaper ?? wallpaperModelList[0],
                    onWallpaperSelected: onWallpaperSelected,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(
                  color: Colors.white,
                  child: PreviewSection(
                    selectedWallpaper: selectedWallpaper,
                  ),
                ),
              ),
            ],
          );
        } else {

          return Column(
            children: [
              Container(
                color: AppTheme.bg,
                child: WallpaperSelect(
                  wallpaper: widget.wallpaper ?? wallpaperModelList[0],
                  onWallpaperSelected: onWallpaperSelected,
                ),
              ),
              Container(
                color: AppTheme.bg,
                child: PreviewSection(
                  selectedWallpaper: selectedWallpaper,
                ),
              ),
            ],
          );
        }
      },
    );
  }
}
