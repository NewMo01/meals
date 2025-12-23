import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/area_repo.dart';
import '../../data/repos/category_repo.dart';
import '../../data/repos/meal_repo.dart';
import '../../logic/cubit/areas_cubit.dart';
import '../../logic/cubit/categories_cubit.dart';
import '../../logic/cubit/random_meal_cubit.dart';
import '../general.dart';
import '../injection.dart';
import '../widgets/area_cat_list.dart';
import '../widgets/home_card.dart';
import '../widgets/text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              RandomMealCubit(repo: getIt<MealRepo>())..getRandomMeal(),
        ),
        BlocProvider(
          create: (_) =>
              CategoriesCubit(repo: getIt<CategoryRepo>())..getCategories(),
        ),
        BlocProvider(
          create: (_) => AreasCubit(repo: getIt<AreaRepo>())..getAreas(),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              child: MyText(
                'GOOD MORNING, DOC',
                family: AppFontFamilies.inriaSans,
                size: 20,
              ),
            ),
            SizedBox(height: screenSize.height * 0.02),
            const HomeCard(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MyText(
                    'Categories',
                    size: 20,
                    family: AppFontFamilies.inriaSans,
                  ),
                  const SizedBox(height: 12),
                  BlocBuilder<CategoriesCubit, CategoriesState>(
                    builder: (context, state) {
                      switch (state) {
                        case CategoriesLoadingState():
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        case CategoriesFailedState():
                          return _buildErrorUI(state.msg);
                        case CategoriesLoadedState():
                          return AreaCatList(
                            isCategory: true,
                            list: state.categories,
                          );
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  const MyText(
                    'Areas',
                    family: AppFontFamilies.inriaSans,
                    size: 20,
                  ),
                  const SizedBox(height: 12),
                  BlocBuilder<AreasCubit, AreasState>(
                    builder: (context, state) {
                      switch (state) {
                        case AreasLoadingState():
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        case AreasFailedState():
                          return _buildErrorUI(state.msg);
                        case AreasLoadedState():
                          return AreaCatList(
                            isCategory: false,
                            list: state.areas,
                          );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildErrorUI(String msg) {
    return SizedBox(
      width: screenSize.width,
      height: screenSize.height * 0.3,
      child: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
            child: Center(
              child: MyText(
                'Error: $msg',
                lines: 3,
                overflow: TextOverflow.fade,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
