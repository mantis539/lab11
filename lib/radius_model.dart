import 'package:flutter/foundation.dart';

class RadiusModel with ChangeNotifier {

  double _topLeft = 10.0;
  double _topRight = 10.0;
  double _bottomLeft = 10.0;
  double _bottomRight = 10.0;

  double get topLeft => _topLeft;
  double get topRight => _topRight;
  double get bottomLeft => _bottomLeft;
  double get bottomRight => _bottomRight;

  void setTopLeft(double newValue) {
    _topLeft = newValue;
    notifyListeners();
  }

  void setTopRight(double newValue) {
    _topRight = newValue;
    notifyListeners();
  }

  void setBottomLeft(double newValue) {
    _bottomLeft = newValue;
    notifyListeners();
  }

  void setBottomRight(double newValue) {
    _bottomRight = newValue;
    notifyListeners();
  }
}