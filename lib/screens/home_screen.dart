import 'package:flutter/material.dart';
import '../widgets/sliders_section.dart';
import '../widgets/blue_box.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Заокруглення контейнера"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            SlidersSection(),
            SizedBox(height: 20),
            BlueBox(),
          ],
        ),
      ),
    );
  }
}
