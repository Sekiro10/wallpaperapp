import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFFBB03B), Color(0xFFEC0C43)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
            child: const Text(
              'Discover Beautiful Wallpapers',
              style: TextStyle(
                fontFamily: 'ClashDisplay',
                fontSize: 50,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          const Text(
            'Discover curated collections of stunning wallpapers.Browse by \n'
                'category, preview in full-screen, and set your favorites.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 22,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
