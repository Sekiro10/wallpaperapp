import 'package:flutter/material.dart';

import '../utils/theme/app_theme.dart';

class FavouriteSection extends StatelessWidget {
  const FavouriteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFFFBB03B), Color(0xFFEC0C43)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ).createShader(bounds),
                    child: const Text(
                      'Saved Wallpapers',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'ClashDisplay',

                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your saved wallpapers collection',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Empty state content
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // YOUR IMAGE GOES HERE - Replace this with your actual image
                    // Example: Image.asset('assets/images/empty_wallpapers.png', width: 120, height: 120)
                    Image.asset(
                      'assets/images/empty_wallpapers.png', // <-- PUT YOUR IMAGE PATH HERE
                      width: 120,
                      height: 120,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback if image not found
                        return Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.wallpaper_outlined,
                            size: 60,
                            color: Colors.grey[400],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 32),

                    // No Saved Wallpapers text
                    const Text(
                      'No Saved Wallpapers',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'ClashDisplay',
                        color: Color(0xFF424242),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Subtitle text
                    Text(
                      'Start saving your favorite wallpapers to see them here',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Browse Wallpapers button
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to browse wallpapers
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFB800),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Browse Wallpapers',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}