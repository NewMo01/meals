import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/meal_repo.dart';
import '../../data/sources/meal_web_service.dart';
import '../../logic/cubit/meals_cubit.dart';
import '../general.dart';
import '../injection.dart';
import '../widgets/text.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailsScreen extends StatelessWidget {
  const MealDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MealsCubit(repo: getIt<MealRepo>())..getMealsBy(BY.id, id),
      child: Scaffold(
        body: BlocBuilder<MealsCubit, MealsState>(
          builder: (context, state) {
            switch (state) {
              case MealsLoadingState():
                return const Center(child: CircularProgressIndicator());
              case MealsFailedState():
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(child: MyText(state.msg)),
                );
              case MealsLoadedState():
                final meal = state.meals.first;
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                        child: Image.network(
                          meal.img,
                          width: double.infinity,
                          filterQuality: FilterQuality.low,
                          fit: BoxFit.cover,
                          height: screenSize.height * 0.3,
                        ),
                      ),
                      //name
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: MyText(
                          meal.name,
                          family: AppFontFamilies.inriaSans,
                          size: screenSize.width * 0.098,
                          weight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              spacing: 6,
                              children: meal.ingredients!
                                  .map((item) => MyText(item ?? '', size: 16))
                                  .toList(),
                            ),
                            Column(
                              spacing: 6,
                              children: meal.measures!
                                  .map((item) => MyText(item ?? '', size: 16))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                      //instructions
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: MyText(
                          meal.instructions!,
                          family: AppFontFamilies.inriaSans,
                          size: 16,
                        ),
                      ),

                      meal.urlSource == null
                          ? const SizedBox()
                          : _buildTxtWithLink(
                              url: meal.urlSource!,
                              txt: 'Youtube Video',
                              color: Colors.red,
                            ),
                      meal.urlSource == null
                          ? const SizedBox()
                          : _buildTxtWithLink(
                              url: meal.urlSource!,
                              txt: 'Source Blog',
                              color: Colors.blueGrey,
                            ),

                      const SizedBox(height: 50),
                    ],
                  ),
                );
              default:
                return const Center();
            }
          },
        ),
      ),
    );
  }

  _buildTxtWithLink({
    required String url,
    required String txt,
    Color color = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () async {
          await _launchUrl(Uri.parse(url));
        },
        child: MyText(
          txt,
          color: color,
          weight: FontWeight.bold,
          family: AppFontFamilies.philosopher,
          size: 26,
        ),
      ),
    );
  }

  Future<void> _launchUrl(Uri url) async {
    try {
      await launchUrl(url);
    } catch (e) {}
  }
}
