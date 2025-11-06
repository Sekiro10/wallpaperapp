import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_preview_model.dart';
import 'package:wallpaperapp/widgets/components/custom_button.dart';

class PreviewSection extends StatelessWidget {
  final WallpaperPreviewModel? selectedWallpaper; // Add parameter

  const PreviewSection({super.key, this.selectedWallpaper});

  @override
  Widget build(BuildContext context) {
    // Use selected wallpaper or default
    final wallpaper = selectedWallpaper ?? wallpaperPreviewList[0];

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 700,
            child: Stack(
              children: [
                Positioned(
                  top: 60,
                  left: 20,
                  child: Text(
                    'Preview',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  top: 60,
                  right: 50,
                  child: Center(
                    child: SizedBox(
                      width: 300,
                      height: 520,
                      child: DeviceFrame(
                        device: Devices.ios.iPhone16Pro,
                        screen: Image.asset(
                          wallpaper.image, // ✅ Dynamic image
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 150,
                  left: 50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Name'),
                      const SizedBox(height: 20),
                      Text(wallpaper.title), // ✅ Dynamic title
                    ],
                  ),
                ),
                Positioned(
                  top: 250,
                  left: 50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tags'),
                      Wrap(
                        spacing: 6.0,
                        runSpacing: 4.0,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(wallpaper.desc), // ✅ Dynamic tag
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('Ambience'),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('Premium'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 330,
                  left: 50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Description'),
                      const SizedBox(height: 10),
                      Text(
                        'Discover the pure beauty of "${wallpaper.title}" \n– your gateway to authentic,\n nature-inspired experiences.',
                        style: TextStyle(),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 450,
                  left: 50,
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset('assets/icons/share.png'),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset('assets/icons/fit.png'),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset('assets/icons/settings.png'),
                      ),
                    ],
                  ),
                ),
                Positioned(bottom: 50, right: 50, child: CustomButtonRow()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}