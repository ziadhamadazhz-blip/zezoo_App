import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/category_list.dart';
import 'package:gap/gap.dart';

class CategoryModel extends StatelessWidget {
  const CategoryModel({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      itemCount: categoryList.length,
      separatorBuilder: (context, index) => const Gap(20),
      itemBuilder: (context, index) {
        final category = categoryList[index];
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(12),
              child: Image.asset(category.image, fit: BoxFit.contain),
            ),
            const Gap(8),
            Text(
              category.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B6B6B),
              ),
            ),
          ],
        );
      },
    );
  }
}
