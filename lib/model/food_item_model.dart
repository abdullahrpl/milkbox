import 'package:flutter/widgets.dart';

class FoodItemModel {
  final String imagepath;
  final String title;
  final String weight;
  final String price;
  final String discountprice;
  final String discount;
  bool isdiscount;

  FoodItemModel({
    required this.imagepath,
    required this.title,
    required this.weight,
    required this.price,
    required this.discountprice,
    required this.discount,
    required this.isdiscount,
  });
}
