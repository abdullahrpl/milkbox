import 'package:flutter/material.dart';
import 'package:skl1_ecommerce_mobile/preferences/assets.dart';
import 'package:skl1_ecommerce_mobile/preferences/color.dart';
import 'package:skl1_ecommerce_mobile/screens/mainscreen/home_screen/home_screen.dart';
import 'package:skl1_ecommerce_mobile/screens/onboarding/onboarding_screen1.dart';

class Onboarding2 extends StatefulWidget {
  const Onboarding2({super.key});

  @override
  State<Onboarding2> createState() => _Onboarding2State();
}

class _Onboarding2State extends State<Onboarding2> {
  final _nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(MyImage.onboarding2),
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
                          color: MyColors.slateBlack[100],
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: MyColors.white,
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
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Onboarding1(),
                                ),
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
                                  Icons.arrow_back_rounded,
                                  color: MyColors.freshGreen,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: MyColors.freshGreen[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                color: MyColors.freshGreen,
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
                              SizedBox(height: 4),
                              rawTextOnboarding2(
                                'What Should we call you?',
                                FontWeight.w700,
                                MyColors.slateBlack,
                                24,
                                -0.3,
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: _nameController,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: MyColors.slateBlack[50]!,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: MyColors.freshGreen[200]!,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  fillColor: MyColors.white,
                                  filled: true,
                                  hint: rawTextOnboarding2(
                                    'Enter your first name',
                                    FontWeight.w400,
                                    MyColors.slateBlack[200]!,
                                    16,
                                    -0.18,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: MyColors.freshGreen,
                                  foregroundColor: MyColors.freshGreen[800],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                onPressed: () {
                                  String name = _nameController.text;
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context)=>HomeScreen(name: name)),
                                    (route)=>false,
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
                                      rawTextOnboarding2(
                                        'Let’s Go',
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

Text rawTextOnboarding2(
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
