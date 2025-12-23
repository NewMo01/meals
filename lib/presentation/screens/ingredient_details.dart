import 'package:flutter/material.dart';
import '../../data/models/ingredient.dart';
import '../general.dart';
import '../widgets/text.dart';

class IngredientDetails extends StatelessWidget {
  const IngredientDetails({super.key, required this.ingredient});

  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 12,
              children: [
                Image.network(
                  ingredient.img,
                  filterQuality: FilterQuality.low,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: screenSize.height * 0.4,
                ),
                MyText(
                  ingredient.name,
                  size: 24,
                  weight: FontWeight.bold,
                  family: AppFontFamilies.philosopher,
                ),
                MyText(
                  ingredient.desc,
                  family: AppFontFamilies.inriaSans,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
