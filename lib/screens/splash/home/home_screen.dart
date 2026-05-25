import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/carousel_controller.dart';
import 'package:flutter_application_5/comopnents/cart_view.dart';
import 'package:flutter_application_5/comopnents/category_fruits_list.dart';
import 'package:flutter_application_5/comopnents/custom_appbar.dart';
import 'package:flutter_application_5/comopnents/custom_text.dart';
import 'package:flutter_application_5/model/category_model.dart';
import 'package:flutter_application_5/model/category_model_fruits.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarouselDemo(),
            const Gap(10),
            SizedBox(height: 110, child: CategoryModel()),
            const Gap(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  CustomText(
                    text: " Fruits",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  Spacer(),
                  CustomText(
                    text: "See All",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ],
              ),
            ),
            const Gap(16),
            SizedBox(height: 290, child: CategoryModelFruits()),
            CartView(),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
