import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skl1_ecommerce_mobile/lib.dart';

part 'sections/header_section.dart';

// Fungsi untuk membuat huruf depan setiap kata menjadi kapital
String capitalizeEachWord(String text) {
  if (text == null || text.isEmpty) {
    return '';
  }
  return text
      .split(' ')
      .map((word) {
        if (word.isEmpty) {
          return '';
        }
        return word[0].toUpperCase() + word.substring(1);
      })
      .join(' ');
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.name});
  final String name;
  @override
  Widget build(BuildContext context) {
    final capitalizedName = capitalizeEachWord(name);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderSection(capitalizedName: capitalizedName),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 17,
                        horizontal: 16.0,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: MyColors.slateBlack[50]!,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: MyColors.freshGreen[200]!,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      fillColor: MyColors.white,
                      filled: true,
                      hint: rawTextHome(
                        'What’s your daily needs?',
                        FontWeight.w400,
                        MyColors.slateBlack[200]!,
                        16,
                        -0.18,
                      ),
                      suffixIcon: Icon(
                        Icons.search,
                        color: MyColors.freshGreen,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  eachSectionTitle('Categories'),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      categories('Fruit', CustomIcon.fruit),
                      categories('Poultry', CustomIcon.poultry),
                      categories('Protein', CustomIcon.protein),
                      categories('Seafood', CustomIcon.seafood),
                    ],
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(color: MyColors.freshGreen[100]),
              child: Column(
                children: [
                  eachSectionTitle('Flash sale 🔥'),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 225,
                    child: ListView(
                      // shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      children: [
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: true)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: true)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: true)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: true)),
                        SizedBox(width: 12,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(color: MyColors.white),
              child: Column(
                children: [
                  eachSectionTitle('Today’s specials'),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 225,
                    child: ListView(
                      // shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      children: [
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: false)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: true)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: false)),
                        SizedBox(width: 12,),
                        FoodItem(item: FoodItemModel(imagepath: MyImage.chickenbreast, title: 'Fresh Milk', weight: '450-500gr /pack', price: '\$22.40', discountprice: '\$32.00', discount: '30%', isdiscount: false)),
                        SizedBox(width: 12,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(color: MyColors.white),
              child: Column(
                children: [
                  eachSectionTitle('Your daily inspiration'),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 225,
                    child: ListView(
                      // shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      children: [
                        
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row eachSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        rawTextHome(title, FontWeight.w700, MyColors.slateBlack, 16, -0.18),
        Row(
          children: [
            rawTextHome('See all', FontWeight.w700, MyColors.freshGreen, 12, 0),
            SizedBox(width: 4),
            Icon(Icons.arrow_forward_ios, size: 10, color: MyColors.freshGreen),
          ],
        ),
      ],
    );
  }

  Column categories(String title, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 55,
          height: 55,
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: MyColors.freshGreen[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(child: Icon(icon, color: MyColors.freshGreen)),
        ),
        SizedBox(height: 8),
        rawTextHome(title, FontWeight.w600, MyColors.slateBlack, 12, 0),
      ],
    );
  }
}

Text rawTextHome(
  String title,
  FontWeight fontWeight,
  Color color,
  double size,
  double letterSpacing, {
  bool? strip,
  Color? decorcolor,
}) {
  return Text(
    title,

    style: TextStyle(
      decoration: (strip ?? false)
          ? TextDecoration.lineThrough
          : TextDecoration.none,
      decorationColor: decorcolor,
      fontWeight: fontWeight,
      color: color,
      fontSize: size,
      letterSpacing: letterSpacing,
    ),
  );
}
