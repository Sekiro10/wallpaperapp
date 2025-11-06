import 'package:flutter/material.dart';

class BrowseTitle extends StatelessWidget {
  const BrowseTitle({super.key});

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
              'Browse Categories',
              style: TextStyle(
                fontFamily: 'ClashDisplay',
                fontSize: 50,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),

        ],
      ),
    );
  }
}

