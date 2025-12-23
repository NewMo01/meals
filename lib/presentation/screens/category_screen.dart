import 'package:flutter/material.dart';
import '../../data/models/category.dart';
import '../../data/sources/meal_web_service.dart';
import '../general.dart';
import '../widgets/text.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: screenSize.height * 0.4,

            child: _buildImg(),
          ),
          Positioned(
            top: screenSize.height * 0.25,
            width: screenSize.width,
            child: _buildCard(),
          ),
          Align(alignment: Alignment.bottomCenter, child: _buildBtn(context)),
        ],
      ),
    );
  }

  _buildBtn(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: screenSize.width * 0.0389,
        bottom: screenSize.height * 0.048,
      ),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.mealsShow,
            arguments: {'name': category.name, 'by': BY.cat},
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: EdgeInsets.symmetric(
            horizontal: screenSize.width * 0.053,
            vertical: 6,
          ),
        ),
        child: MyText(
          'Continue',
          size: screenSize.width * 0.068,
          weight: FontWeight.bold,
          family: AppFontFamilies.philosopher,
        ),
      ),
    );
  }

  _buildCard() {
    return Card(
      elevation: 8,
      color: Colors.white60,
      margin: EdgeInsets.symmetric(horizontal: screenSize.width * 0.039),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(screenSize.width * 0.019),
        child: Center(
          child: MyText(
            category.desc,
            size: screenSize.width * 0.0389,
            lines: 22,
            align: TextAlign.center,
          ),
        ),
      ),
    );
  }

  _buildImg() {
    return Hero(
      tag: category.name,
      child: Image.network(
        category.img,
        filterQuality: FilterQuality.low,
        fit: BoxFit.cover,
      ),
    );
  }
}
