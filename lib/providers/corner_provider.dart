import 'package:flutter/material.dart';

class CornerProvider extends ChangeNotifier {
  double topLeft = 20;
  double topRight = 20;
  double bottomLeft = 20;
  double bottomRight = 20;

  void setTopLeft(double value) {
    topLeft = value;
    notifyListeners();
  }

  void setTopRight(double value) {
    topRight = value;
    notifyListeners();
  }

  void setBottomLeft(double value) {
    bottomLeft = value;
    notifyListeners();
  }

  void setBottomRight(double value) {
    bottomRight = value;
    notifyListeners();
  }
}
