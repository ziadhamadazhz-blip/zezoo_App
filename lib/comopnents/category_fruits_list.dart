import 'package:flutter/material.dart';

class CategoryFruitsList {
  final String title;
  final String image;
  final rate;
  final icon;

  final price;

  CategoryFruitsList({
    required this.title,
    required this.image,
    required this.rate,

    required this.price,
    this.icon,
  });
}

List<CategoryFruitsList> categoryFruitsList = [
  CategoryFruitsList(
    title: "Banana",
    image: "assets/fruits/banana.png",
    rate: "4.8",
    icon: Icons.star,
    price: "100\$",
  ),
  CategoryFruitsList(
    title: "Orange",
    image: "assets/fruits/orange.png",
    rate: "4.2",
    icon: Icons.star,
    price: "111\$",
  ),
  CategoryFruitsList(
    title: "papper",
    image: "assets/fruits/papper.png",
    rate: "4.9",
    icon: Icons.star,
    price: "122\$",
  ),
];
