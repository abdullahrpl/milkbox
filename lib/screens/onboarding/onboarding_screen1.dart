import 'package:flutter/material.dart';
import 'package:skl1_ecommerce_mobile/preferences/assets.dart';
import 'package:skl1_ecommerce_mobile/preferences/color.dart';
import 'package:skl1_ecommerce_mobile/screens/onboarding/onboarding_screen2.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(MyImage.onboarding1),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: MyColors.white,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: MyColors.slateBlack[100],
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      SizedBox(height: 400),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: MyColors.freshGreen[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.arrow_back_rounded,
                                color: MyColors.freshGreen,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => Onboarding2())
                                  );
                            },
                            child: Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: MyColors.freshGreen[50],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_forward_rounded,
                                  color: MyColors.freshGreen,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 150),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: MyColors.white,
                          border: Border.all(color: MyColors.slateBlack[50]!),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              rawTextOnboarding1(
                                'Welcome to VegBox',
                                FontWeight.w400,
                                MyColors.slateBlack[200]!,
                                16,
                                -0.18,
                              ),
                              SizedBox(height: 4),
                              rawTextOnboarding1(
                                'Effortless access for your daily milk needs.',
                                FontWeight.w700,
                                MyColors.slateBlack,
                                24,
                                -0.3,
                              ),
                              SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => Onboarding2())
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      rawTextOnboarding1(
                                        'Next',
                                        FontWeight.w600,
                                        MyColors.white,
                                        16,
                                        -0.18,
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: MyColors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Text rawTextOnboarding1(
  String title,
  FontWeight fontWeight,
  Color color,
  double size,
  double letterSpacing,
) {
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
