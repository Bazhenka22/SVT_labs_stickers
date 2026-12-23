import 'package:flutter/material.dart';
import 'ui/_ui.dart';
import 'ui_kit/_ui_kit.dart';
import 'states/_states.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => StickerState().driver.build((snapshot) =>
    StickerScope(snapshot: snapshot, child: MaterialApp(
      title: 'Sunny Stickers',
      theme: snapshot.light ? AppTheme.lightTheme : AppTheme.darkTheme,
      home: const HomeScreen(),
    )),
  );
}
