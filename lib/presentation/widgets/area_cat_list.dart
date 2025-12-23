import 'package:flutter/material.dart';
import '../../data/models/category.dart';
import '../../data/sources/meal_web_service.dart';

import '../general.dart';
import 'text.dart';

class AreaCatList extends StatelessWidget {
  const AreaCatList({super.key, required this.isCategory, required this.list});

  final bool isCategory;
  final List<dynamic> list;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: screenSize.height * 0.18,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return SizedBox(
            width: screenSize.width * 0.473,
            height: screenSize.height * 0.18,
            child: isCategory
                ? _buildCategory(context, index)
                : _buildArea(context, index),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 18),
        itemCount: list.length,
      ),
    );
  }

  _buildCategory(BuildContext context, int index) {
    final Category category = list[index];
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.category,
          arguments: category,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: category.name,
              child: Image.network(fit: BoxFit.cover, category.img),
            ),
            ColoredBox(color: Colors.black45),
            Align(
              alignment: Alignment.center,
              child: MyText(
                category.name,
                family: AppFontFamilies.karantina,
                color: Colors.white,
                size: screenSize.height * 0.0437,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildArea(BuildContext context, int index) {
        final String area = list[index];

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.mealsShow, arguments: {'name':area,'by':BY.area});
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),

        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              fit: BoxFit.cover,
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjxqOctkdLXZJINmxeJ0OJx3ynUQNNWOUPNQ&s',
            ),
            ColoredBox(color: Colors.black45),
            Align(
              alignment: Alignment.center,

              child: MyText(
                list[index],
                family: AppFontFamilies.karantina,
                color: Colors.white,
                size: screenSize.height * 0.0437,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
