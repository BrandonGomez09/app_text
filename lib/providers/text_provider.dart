// lib/providers/text_provider.dart

import 'package:flutter/material.dart';

class TextProvider with ChangeNotifier {
  // --- Estados de Estilo ---
  double _fontSize = 16.0;
  bool _isBold = false;
  bool _isItalic = false;
  bool _isUnderlined = false;
  TextAlign _textAlign = TextAlign.left;

  // --- NUEVO: Estados de la Paleta de Colores ---
  Color _backgroundColor = Colors.white;
  Color _textColor = Colors.black;
  Color _controlPanelColor = Colors.grey[200]!;

  // --- Getters de Estilo ---
  double get fontSize => _fontSize;
  bool get isBold => _isBold;
  bool get isItalic => _isItalic;
  bool get isUnderlined => _isUnderlined;
  TextAlign get textAlign => _textAlign;

  // --- NUEVO: Getters de Color ---
  Color get backgroundColor => _backgroundColor;
  Color get textColor => _textColor;
  Color get controlPanelColor => _controlPanelColor;

  // --- Métodos de Estilo ---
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

  // --- NUEVO: Método para cambiar la paleta de colores ---
  void updatePalette(String theme) {
    switch (theme) {
      case 'dark':
        _backgroundColor = const Color(0xFF212121); // Gris oscuro
        _textColor = Colors.white;
        _controlPanelColor = const Color(0xFF333333); // Gris un poco más claro
        break;
      case 'sepia':
        _backgroundColor = const Color(0xFFF1E4C9); // Color pergamino
        _textColor = const Color(0xFF4E342E); // Café oscuro
        _controlPanelColor = const Color(0xFFD3BBA2); // Sepia más claro
        break;
      default: // 'light' o cualquier otro valor
        _backgroundColor = Colors.white;
        _textColor = Colors.black;
        _controlPanelColor = Colors.grey[200]!;
        break;
    }
    notifyListeners(); // Notifica a la UI que los colores han cambiado
  }

  void resetStyles() {
    _fontSize = 16.0;
    _isBold = false;
    _isItalic = false;
    _isUnderlined = false;
    _textAlign = TextAlign.left;
    updatePalette('light'); // Ahora el reseteo también restablece los colores
    // notifyListeners() ya es llamado dentro de updatePalette
  }
}