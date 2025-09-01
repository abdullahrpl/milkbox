import 'package:flutter/material.dart';

class MyColors {
  MyColors._();
 

  // TODO: primary colors
  static const freshGreen = MaterialColor(0xff48B7FF, {

    50: Color(0xffE9FFFF), 
    100: Color(0xffDDF4FF),
    200: Color(0xffC4ECFE),
    300: Color(0xff9BD9FE),
    400: Color(0xff6DC6FE),
    500: Color(0xff48B7FF),
    600: Color(0xff21A9FF),
    700: Color(0xff1D9CFE),
    800: Color(0xff1689FE),
    900: Color(0xff1177FE),
  });

  static const brightOrange = MaterialColor(0xffFFAF00, {

    50: Color(0xffFFF7E6),
    100: Color(0xffFFE6B0),
    200: Color(0xffFFDA8A),
    300: Color(0xffFFC954),
    400: Color(0xffFFBF33),
    500: Color(0xffFFAF00),
    600: Color(0xffE89F00),
    700: Color(0xffB57C00),
    800: Color(0xff8C6000),
    900: Color(0xff6B4A00),
  });
  // TODO: primary colors end


  // TODO: neutral colors 
  static const slateBlack = MaterialColor(0xff1C2229, {

    50: Color(0xffE8E9EA),
    100: Color(0xffB9BABD),
    200: Color(0xff97999D),
    300: Color(0xff676B70),
    400: Color(0xff494E54),
    500: Color(0xff1C2229),
    600: Color(0xff191F25),
    700: Color(0xff14181D),
    800: Color(0xff0F1317),
    900: Color(0xff0C0E11),
  });

  static const white = MaterialColor(0xffFFFFFF, {
  });

  static const softWhite = MaterialColor(0xffF9F9F9, {
  });
  // TODO: neutral colors end


  // TODO: semantic colors

  static const success = MaterialColor(0xff38D179, {

    50: Color(0xffEBFAF2),
    100: Color(0xffC1F1D5),
    500: Color(0xff38D179),
    800: Color(0xff1F7343),
  });

  static const danger = MaterialColor(0xffEF4250, {

    50: Color(0xffFDECEE),
    100: Color(0xffFAC4C9),
    500: Color(0xffEF4250),
    800: Color(0xff83242C),
  });

  static const info = MaterialColor(0xff007BFF, {

    50: Color(0xffE6F2FF),
    100: Color(0xffB0D6FF),
    500: Color(0xff007BFF),
    800: Color(0xff00448C),
  });

  static const warning = MaterialColor(0xffFFDD28, {

    50: Color(0xffFFFCEA),
    100: Color(0xffFFF4BC),
    500: Color(0xffFFDD28),
    800: Color(0xff8C7A16),
  });
}
