import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class BlueBox extends StatelessWidget {
  const BlueBox({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CornerProvider>(context);

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(provider.topLeft),
          topRight: Radius.circular(provider.topRight),
          bottomLeft: Radius.circular(provider.bottomLeft),
          bottomRight: Radius.circular(provider.bottomRight),
        ),
      ),
    );
  }
}
