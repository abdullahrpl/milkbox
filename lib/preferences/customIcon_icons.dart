// Place fonts/CustomIcon.ttf in your fonts/ directory and
// add the following to your pubspec.yaml
// flutter:
//   fonts:
//    - family: CustomIcon
//      fonts:
//       - asset: fonts/CustomIcon.ttf
import 'package:flutter/widgets.dart';

class CustomIcon {
  CustomIcon._();

  static const String _fontFamily = 'CustomIcon';

  static const IconData poultry = IconData(0xe900, fontFamily: _fontFamily);
  static const IconData protein = IconData(0xe901, fontFamily: _fontFamily);
  static const IconData seafood = IconData(0xe903, fontFamily: _fontFamily);
  static const IconData fruit = IconData(0xe904, fontFamily: _fontFamily);
}
