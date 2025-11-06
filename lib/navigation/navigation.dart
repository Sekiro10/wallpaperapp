import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_model.dart';
import 'package:wallpaperapp/screens/browse_section.dart';
import 'package:wallpaperapp/screens/favourite_section.dart';
import 'package:wallpaperapp/screens/homepage.dart';
import 'package:wallpaperapp/screens/settings_section.dart';
import 'package:wallpaperapp/widgets/detailspage/customize_page.dart';
import 'package:wallpaperapp/widgets/detailspage/wallpaper_settings.dart';
import '../utils/theme/app_theme.dart';

class Navigation extends StatefulWidget {
  final int initialIndex;
  final WallpaperModel? wallpaper;

  const Navigation({
    super.key,
    this.initialIndex = 0,
    this.wallpaper,
  });

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    // Create screens list - add WallpaperSettings at index 5
    final List<Widget> screens = [
      const Homepage(),
      const BrowseSection(),
      const FavouriteSection(),
      const SettingsSection(),
      widget.wallpaper != null
          ? CustomizePage(wallpaper: widget.wallpaper!)
          : const CustomizePage(),
      const WallpaperSettings(), // Index 5 (not shown in nav bar)
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppTheme.bar,
        toolbarHeight: 70,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 🔹 Logo + Title
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    'assets/icons/logo.png',
                    height: 30,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Wallpaper Studio',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),

            // 🔹 Nav Items
            Row(
              children: [
                _buildNavItem(
                  img: 'assets/icons/home.png',
                  selectedImg: 'assets/icons/home.png',
                  label: 'Home',
                  index: 0,
                ),
                const SizedBox(width: 8),
                _buildNavItem(
                  img: 'assets/icons/category.png',
                  selectedImg: 'assets/icons/category.png',
                  label: 'Browse',
                  index: 1,
                ),
                const SizedBox(width: 8),
                _buildNavItem(
                  img: 'assets/icons/fav.png',
                  selectedImg: 'assets/icons/fav.png',
                  label: 'Favorites',
                  index: 2,
                ),
                const SizedBox(width: 8),
                _buildNavItem(
                  img: 'assets/icons/settings.png',
                  selectedImg: 'assets/icons/settings.png',
                  label: 'Settings',
                  index: 3,
                ),
              ],
            ),
          ],
        ),
      ),

      body: screens[_selectedIndex],
    );
  }

  Widget _buildNavItem({
    required String img,
    required String selectedImg,
    required String label,
    required int index,
  }) {
    final bool isSelected = _selectedIndex == index;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.grey.shade200 : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Image.asset(
                isSelected ? selectedImg : img,
                height: 22,
                color: isSelected ? Colors.black : Colors.grey.shade500,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 14,
                  color: isSelected ? Colors.grey.shade700 : Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}