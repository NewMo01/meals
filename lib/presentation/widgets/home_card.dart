import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/random_meal_cubit.dart';
import '../general.dart';
import 'text.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenSize.height * 0.274,
      width: double.infinity,
      child: BlocBuilder<RandomMealCubit, RandomMealState>(
        builder: (context, state) {
          switch (state) {
            case RandomMealLoadingState():
              return const Center(child: CircularProgressIndicator());
            case RandomMealLoadedstate():
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.mealDetails,
                    arguments: state.meal.id,
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: Stack(
                    fit: StackFit.expand,
                    alignment: Alignment.center,
                    children: [
                      Image.network(
                        state.meal.img,
                        height: screenSize.height * 0.274,
                        filterQuality: FilterQuality.high,

                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),

                      ColoredBox(
                        color: Colors.black54,
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: MyText(
                              state.meal.name,
                              family: AppFontFamilies.philosopher,
                              size: 32,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            case RandomMealFailedState():
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: MyText(
                    'Error: ${state.msg}',
                    lines: 3,
                    overflow: TextOverflow.fade,
                  ),
                ),
              );
          }
        },
      ),
    );
  }
}
