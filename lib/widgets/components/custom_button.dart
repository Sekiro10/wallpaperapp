import 'package:flutter/material.dart';
import 'package:wallpaperapp/widgets/components/page_slide.dart';
import 'package:wallpaperapp/widgets/detailspage/wallpaper_settings.dart';

import '../../navigation/navigation.dart';

class CustomButtonRow extends StatefulWidget {
  const CustomButtonRow({super.key});

  @override
  State<CustomButtonRow> createState() => _CustomButtonRowState();
}

class _CustomButtonRowState extends State<CustomButtonRow> {
  bool isWallpaperSaved = false;
  bool isFavoriteSaved = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Save to favorites
        InkWell(
          onTap: () {
            setState(() {
              isFavoriteSaved = !isFavoriteSaved;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: isFavoriteSaved ? Color(0xFFFBB03B) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isFavoriteSaved ? Color(0xFFFBB03B) : Colors.grey.shade400,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.favorite,
                  color: isFavoriteSaved ? Colors.white : Colors.transparent,
                ),
                const SizedBox(width: 8),
                Text(
                  'Save to favorites',
                  style: TextStyle(
                    fontSize: 16,
                    color: isFavoriteSaved ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Save wallpaper
        InkWell(
          onTap: () {
            setState(() {
              isWallpaperSaved = !isWallpaperSaved;
            });
            // From SettingsSection or anywhere:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => Navigation(initialIndex: 5),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: isWallpaperSaved ? Color(0xFFFBB03B) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isWallpaperSaved ? Color(0xFFFBB03B) : Colors.grey.shade400,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Set to wallpaper',
                  style: TextStyle(
                    fontSize: 16,
                    color: isWallpaperSaved ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
