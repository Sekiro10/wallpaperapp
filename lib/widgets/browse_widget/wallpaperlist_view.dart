import 'package:flutter/material.dart';
import 'package:wallpaperapp/model/wallpaper_model.dart';

import '../../navigation/navigation.dart';

class WallpaperListView extends StatelessWidget {
  const WallpaperListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: wallpaperModelList.length,
      itemBuilder: (context, index) {
        final wallpaper = wallpaperModelList[index];

        return Column(
          children: [
            // 🔹 Wrap the Row with GestureDetector or InkWell for tap handling
            InkWell(
              onTap: () {
                // Navigate to CustomizePage (index 4 in Navigation)
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Navigation(initialIndex: 4),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  // 🖼️ Image section
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      wallpaper.img,
                      height: 120,
                      width: 180,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // 📝 Text section
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            wallpaper.title,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            wallpaper.desc,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              wallpaper.text,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                                color: Colors.grey.shade800,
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

            // 🔹 Divider line between items
            if (index != wallpaperModelList.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(
                  thickness: 1,
                  color: Color(0xFFE0E0E0),
                ),
              ),
          ],
        );
      },
    );
  }
}