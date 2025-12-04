import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CornerProvider>(context);

    Widget buildSlider({
      required String label,
      required double value,
      required Function(double) onChanged,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ${value.toStringAsFixed(0)}"),
          Slider(
            min: 0,
            max: 100,
            value: value,
            onChanged: onChanged,
          ),
        ],
      );
    }

    return Column(
      children: [
        buildSlider(
          label: "Верхній лівий",
          value: provider.topLeft,
          onChanged: provider.setTopLeft,
        ),
        buildSlider(
          label: "Верхній правий",
          value: provider.topRight,
          onChanged: provider.setTopRight,
        ),
        buildSlider(
          label: "Нижній лівий",
          value: provider.bottomLeft,
          onChanged: provider.setBottomLeft,
        ),
        buildSlider(
          label: "Нижній правий",
          value: provider.bottomRight,
          onChanged: provider.setBottomRight,
        ),
      ],
    );
  }
}
