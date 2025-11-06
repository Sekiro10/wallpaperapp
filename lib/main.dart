import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallpaperapp/navigation/navigation.dart';
import 'package:wallpaperapp/screens/homepage.dart';
import 'package:wallpaperapp/widgets/detailspage/customize_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wallpaper Preview',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const Navigation(),
    );
  }
}
