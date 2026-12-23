import 'package:flutter/material.dart';

import 'ui/_ui.dart';
import 'states/_states.dart';
import 'ui_kit/_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: StickerState().isLight,
      builder: (_, light, __) => MaterialApp(
        title: 'Sunny Stickers',
        theme: light ? AppTheme.lightTheme : AppTheme.darkTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
