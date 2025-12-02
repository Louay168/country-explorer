import 'package:flutter/material.dart';

enum BackgroundPalette { lightBlue, red, pink }

class BackgroundColorProvider extends ChangeNotifier {
  BackgroundPalette _palette = BackgroundPalette.lightBlue;

  BackgroundPalette get palette => _palette;

  Color get color {
    switch (_palette) {
      case BackgroundPalette.lightBlue:
        return const Color(0xFFE3F2FD); // Bleu clair
      case BackgroundPalette.red:
        return const Color(0xFFFFEBEE); // Rouge très clair (Red 50)
      case BackgroundPalette.pink:
        return const Color(0xFFFCE4EC); // Rose très clair (Pink 50)
    }
  }

  void cycle() {
    switch (_palette) {
      case BackgroundPalette.lightBlue:
        _palette = BackgroundPalette.red;
        break;
      case BackgroundPalette.red:
        _palette = BackgroundPalette.pink;
        break;
      case BackgroundPalette.pink:
        _palette = BackgroundPalette.lightBlue;
        break;
    }
    notifyListeners();
  }
}

