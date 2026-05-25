import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/category_fruits_list.dart';
import 'package:flutter_application_5/comopnents/custom_text.dart';
import 'package:flutter_application_5/model/cart_controller.dart';
import 'package:gap/gap.dart';

class CategoryModelFruits extends StatelessWidget {
  const CategoryModelFruits({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      itemCount: categoryFruitsList.length,
      separatorBuilder: (context, index) => const Gap(20),
      itemBuilder: (context, index) {
        final category = categoryFruitsList[index];
        return FruitItemCard(category: category);
      },
    );
  }
}

class FruitItemCard extends StatefulWidget {
  final CategoryFruitsList category;
  const FruitItemCard({super.key, required this.category});

  @override
  State<FruitItemCard> createState() => _FruitItemCardState();
}

class _FruitItemCardState extends State<FruitItemCard> {
  int count = 0;
  void increment() {
    setState(() {
      if (count == 0) {
        CartController.addToCart(widget.category);
      }
      count++;
    });
  }

  void decrement() {
    if (count > 0) {
      setState(() {
        count--;
        if (count == 0) {
          CartController.removeFromCart(widget.category);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(color: Color(0xFFF6F6F6)),
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: Image.asset(widget.category.image, fit: BoxFit.contain),
              ),
              const Gap(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(onPressed: decrement, icon: Icon(Icons.remove)),
                  CustomText(
                    text: count.toString(),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  IconButton(onPressed: increment, icon: Icon(Icons.add)),
                ],
              ),
            ],
          ),
        ),
        const Gap(8),
        CustomText(
          text: widget.category.title,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF6B6B6B),
        ),
        CustomText(
          text: widget.category.price,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF6B6B6B),
        ),
        Row(
          children: [
            Icon(Icons.star, color: Colors.yellow),
            CustomText(
              text: widget.category.rate,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ],
    );
  }
}
