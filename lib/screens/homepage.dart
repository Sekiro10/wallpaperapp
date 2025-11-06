import 'package:flutter/material.dart';
import 'package:wallpaperapp/widgets/homewidgets/category_section.dart';
import 'package:wallpaperapp/widgets/homewidgets/title_section.dart';

import '../utils/theme/app_theme.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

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
                    TitleSection(),
                  ],
                ),
                const SizedBox(height: 20),
                CategorySection()

            ],
          ),
        ) ,
      )),
    );
  }
}
