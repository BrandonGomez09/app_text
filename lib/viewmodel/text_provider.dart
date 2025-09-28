import 'package:flutter/material.dart';

class TextProvider with ChangeNotifier {
  double _fontSize = 16.0;
  bool _isBold = false;
  bool _isItalic = false;
  bool _isUnderlined = false;
  TextAlign _textAlign = TextAlign.left;
  Color _backgroundColor = Colors.white;
  Color _textColor = Colors.black;
  Color _controlPanelColor = Colors.grey[200]!;

  double get fontSize => _fontSize;
  bool get isBold => _isBold;
  bool get isItalic => _isItalic;
  bool get isUnderlined => _isUnderlined;
  TextAlign get textAlign => _textAlign;
  Color get backgroundColor => _backgroundColor;
  Color get textColor => _textColor;
  Color get controlPanelColor => _controlPanelColor;

  void updateFontSize(double newSize) {
    _fontSize = newSize;
    notifyListeners();
  }

  void toggleBold() {
    _isBold = !_isBold;
    notifyListeners();
  }

  void toggleItalic() {
    _isItalic = !_isItalic;
    notifyListeners();
  }

  void toggleUnderlined() {
    _isUnderlined = !_isUnderlined;
    notifyListeners();
  }

  void updateAlignment(TextAlign newAlignment) {
    _textAlign = newAlignment;
    notifyListeners();
  }

  void updatePalette(String theme) {
    switch (theme) {
      case 'dark':
        _backgroundColor = const Color(0xFF212121);
        _textColor = Colors.white;
        _controlPanelColor = const Color(0xFF333333);
        break;
      case 'sepia':
        _backgroundColor = const Color(0xFFF1E4C9);
        _textColor = const Color(0xFF4E342E);
        _controlPanelColor = const Color(0xFFD3BBA2);
        break;
      default:
        _backgroundColor = Colors.white;
        _textColor = Colors.black;
        _controlPanelColor = Colors.grey[200]!;
        break;
    }
    notifyListeners();
  }

  void resetStyles() {
    _fontSize = 16.0;
    _isBold = false;
    _isItalic = false;
    _isUnderlined = false;
    _textAlign = TextAlign.left;
    updatePalette('light');
  }
}