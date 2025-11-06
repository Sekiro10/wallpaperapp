import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_model.dart';
import 'package:wallpaperapp/widgets/browse_widget/wallpaperlist_view.dart';
import 'package:wallpaperapp/widgets/homewidgets/walllpapers.dart';

class BrowseCategory extends StatefulWidget {
  const BrowseCategory({super.key});

  @override
  State<BrowseCategory> createState() => _BrowseCategoryState();
}

class _BrowseCategoryState extends State<BrowseCategory>
    with SingleTickerProviderStateMixin {
  bool isGridView = true; // 👈 controls layout mode

  late AnimationController _iconController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.9,
      upperBound: 1.0,
    );
    _scaleAnimation =
        CurvedAnimation(parent: _iconController, curve: Curves.easeOutBack);
  }

  @override
  void dispose() {
    _iconController.dispose();
    super.dispose();
  }

  void _onIconTap(bool grid) {
    _iconController.forward(from: 0.9);
    setState(() => isGridView = grid);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Explore our curated collections of stunning wallpapers',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 22,
                    height: 1.4,
                  ),
                ),
              ),
              const Spacer(),
              // 🟧 Grid icon with bounce
              ScaleTransition(
                scale: _scaleAnimation,
                child: GestureDetector(
                  onTap: () => _onIconTap(true),
                  child: Image.asset(
                    'assets/icons/grid.png',
                    height: 24,
                    color: isGridView
                        ? const Color(0xFFFFA821)
                        : Colors.grey.shade400,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // 🟧 List icon with bounce
              ScaleTransition(
                scale: _scaleAnimation,
                child: GestureDetector(
                  onTap: () => _onIconTap(false),
                  child: Image.asset(
                    'assets/icons/list.png',
                    height: 24,
                    color: !isGridView
                        ? const Color(0xFFFFA821)
                        : Colors.grey.shade400,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // 🪄 Fade + Scale Animation between Grid & List
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.97, end: 1.0).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOut),
                  ),
                  child: child,
                ),
              );
            },
            child: isGridView
                ? GridView.builder(
              key: const ValueKey('grid'),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: wallpaperModelList.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 250 / 140,
              ),
              itemBuilder: (context, index) {
                return WallpaperTile(
                    wallpaper: wallpaperModelList[index]);
              },
            )
                : const WallpaperListView(key: ValueKey('list')),
          ),
        ],
      ),
    );
  }
}
