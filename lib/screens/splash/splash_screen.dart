import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skl1_ecommerce_mobile/preferences/assets.dart';
import 'package:skl1_ecommerce_mobile/preferences/color.dart';
import 'package:skl1_ecommerce_mobile/screens/onboarding/onboarding_screen1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Onboarding1()),
        (route) => false,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(MyImage.splash),
            fit: BoxFit.cover,
          ),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: SvgPicture.asset(MyImage.logo),
            ),
            SizedBox(width: 14),
            rawText('MilkBox', FontWeight.w800, MyColors.freshGreen[500]!, 40, -0.35,),
          ],
        ),
      ),

      // Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,

      //     children: [
      //       // SvgPicture.asset(MyImage.splash, width: 200, height: 200),
      //       Image.asset(MyImage.splash),
      //       Text('VegBox', style: TextStyle(fontWeight: FontWeight.w800, color: MyColors.freshGreen[500], fontSize: 40, letterSpacing: -0.35),),
      //     ],
      //   ),
      // ),
    );
  }

  Text rawText(String title, FontWeight fontWeight, Color color, double size, double letterSpacing) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: fontWeight,
        color: color,
        fontSize: size,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
