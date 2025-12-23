import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/meal.dart';
import '../../data/repos/meal_repo.dart';
import '../../data/sources/meal_web_service.dart';
import '../../logic/cubit/meals_cubit.dart';
import '../general.dart';
import '../injection.dart';
import '../widgets/text.dart';

class MealsGridScreen extends StatelessWidget {
  const MealsGridScreen({super.key, required this.name, required this.by});

  final String name;
  final BY by;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              MealsCubit(repo: getIt<MealRepo>())..getMealsBy(by, name),
          child: BlocBuilder<MealsCubit, MealsState>(
            builder: (blocContext, state) {
              switch (state) {
                case MealsLoadingState():
                  return const Center(child: CircularProgressIndicator());
                case MealsLoadedState():
                  return GridView.builder(
                    itemCount: state.meals.length,
                    padding: const EdgeInsets.all(22),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 3 / 2,
                    ),
                    itemBuilder: (_, index) {
                      final Meal meal = state.meals[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.mealDetails,
                            arguments: meal.id,
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            meal.img,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.low,
                          ),
                        ),
                      );
                    },
                  );
                case MealsFailedState():
                  return Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                    child: Center(child: MyText(state.msg)),
                  );
                default:
                  return const SizedBox();
              }
            },
          ),
        ),
      ),
    );
  }
}
