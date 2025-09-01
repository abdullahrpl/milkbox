import 'package:flutter/material.dart';
import 'package:skl1_ecommerce_mobile/preferences/color.dart';
import 'package:skl1_ecommerce_mobile/screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.light(),
        fontFamily: 'Satoshi',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: MyColors.freshGreen,
            foregroundColor: MyColors.freshGreen[800],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: EdgeInsets.symmetric(vertical: 17, horizontal: 16.0),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: MyColors.slateBlack[50]!,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: MyColors.freshGreen[200]!,
                    width: 2,
                  ),
                ),
                fillColor: MyColors.white,
                filled: true,
        )
      ),
      home: const SplashScreen(),
    );
  }
}
