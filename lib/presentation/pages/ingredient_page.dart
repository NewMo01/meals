import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/ingredient_repo.dart';
import '../../logic/cubit/ingredients_cubit.dart';
import '../general.dart';
import '../injection.dart';
import '../widgets/text.dart';

class IngredientPage extends StatelessWidget {
  const IngredientPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          IngredientsCubit(repo: getIt<IngredientRepo>())..getIngredients(),
      child: BlocBuilder<IngredientsCubit, IngredientsState>(
        builder: (context, state) {
          switch (state) {
            case IngredientsLoadingState():
              return const Center(child: CircularProgressIndicator());
            case IngredientsFailedState():
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: MyText(
                    state.msg,
                    size: 16,
                    family: AppFontFamilies.philosopher,
                    weight: FontWeight.bold,
                  ),
                ),
              );
            case IngredientsLoadedState():
              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 2 / 3.5,
                ),
                itemBuilder: (_, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.ingredientDetails,
                        arguments: state.ingredients[index],
                      );
                    },
                    child: SizedBox(
                      child: Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Image.network(
                          state.ingredients[index].img,
                          filterQuality: FilterQuality.low,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  );
                },
              );
          }
        },
      ),
    );
  }
}
