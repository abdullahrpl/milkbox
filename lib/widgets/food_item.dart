import 'package:skl1_ecommerce_mobile/lib.dart';
import 'package:flutter/material.dart';

class FoodItem extends StatelessWidget {
  const FoodItem({super.key, required this.item});

  final FoodItemModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 155,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: MyColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MyColors.slateBlack[50]!, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          // 🔹 Ganti Container jadi Stack supaya bisa overlay badge diskon
          Stack(
            children: [
              Container(
                width: 129,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(item.imagepath),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              // 🔹 Badge diskon di pojok kanan atas
              Positioned(
                top: 6,
                right: 6,
                child: item.isdiscount
                    ? Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: MyColors.danger,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.discount,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : SizedBox(),
              ),
            ],
          ),
          SizedBox(height: 8),
          rawTextHome(
            item.title,
            FontWeight.w600,
            MyColors.slateBlack,
            16,
            -0.18,
          ),
          rawTextHome(
            item.weight,
            FontWeight.w300,
            MyColors.slateBlack[200]!,
            10,
            0,
          ),
          SizedBox(height: 7.5),
          Row(
            children: [
              Row(
                children: [
                  rawTextHome(
                    item.price,
                    FontWeight.w900,
                    MyColors.slateBlack,
                    12,
                    0,
                  ),
                  SizedBox(width: 4),
                  item.isdiscount
                                ?  rawTextHome(
                                    item.discountprice,
                                    FontWeight.w200,
                                    MyColors.danger,
                                    10,
                                    0,
                                    strip: true,
                                    decorcolor: MyColors.danger,
                                  )
                                : Text(''),
                ],
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: MyColors.freshGreen[200],
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: MyColors.freshGreen,
                  size: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
