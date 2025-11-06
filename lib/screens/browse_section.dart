import 'package:flutter/material.dart';
import 'package:wallpaperapp/widgets/browse_widget/browse_category.dart';
import 'package:wallpaperapp/widgets/browse_widget/browse_title.dart';

import '../utils/theme/app_theme.dart';

class BrowseSection extends StatelessWidget {
  const BrowseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Row(
                children: [
                  BrowseTitle(),
                ],
              ),

              BrowseCategory()
            ],
          ),
        ) ,
      )),
    );
  }
}
