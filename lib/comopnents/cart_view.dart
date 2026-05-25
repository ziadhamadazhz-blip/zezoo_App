import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/custom_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:flutter_application_5/comopnents/category_fruits_list.dart';
import 'package:flutter_application_5/model/cart_controller.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(12),
        ),
        width: double.infinity,
        height: 80,

        child: Row(
          children: [
            Flexible(
              child: ValueListenableBuilder<List<CategoryFruitsList>>(
                valueListenable: CartController.cartItems,
                builder: (context, items, _) {
                  if (items.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text(
                        "Empty Cart",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5010),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Image.asset(items[index].image, fit: BoxFit.contain),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const Gap(16),

            Container(width: 3, height: 40, color: Colors.white),
            Gap(35),
            CustomText(
              text: "View Basket",
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            Gap(5),
            SvgPicture.asset("assets/icons/basket.svg", color: Colors.white),
          ],
        ),
      ),
    );
  }
}
