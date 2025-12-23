import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/area_repo.dart';
import '../../data/repos/category_repo.dart';
import '../../data/repos/ingredient_repo.dart';
import '../../data/repos/meal_repo.dart';
import '../../data/sources/meal_web_service.dart';
import '../../logic/cubit/meals_cubit.dart';
import '../../logic/cubit/quick_list_cubit.dart';
import '../../logic/cubit/selection_cubit.dart';
import '../general.dart';
import '../injection.dart';
import '../widgets/text.dart';

// Quick list cubit
// meals by cubit

class SearchPage extends StatelessWidget {
  SearchPage({super.key});

  final List<String> names = [
    'Search',
    'By Category',
    'By Area',
    'By Ingredient',
  ];
  final List<BY> options = [BY.letter, BY.cat, BY.area, BY.ingredient];

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SelectionCubit()),
        BlocProvider(
          create: (context) => QuickListCubit(
            areaRepo: getIt<AreaRepo>(),
            categoryRepo: getIt<CategoryRepo>(),
            ingredientRepo: getIt<IngredientRepo>(),
          ),
        ),
        BlocProvider(create: (context) => MealsCubit(repo: getIt<MealRepo>())),
      ],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSelectionList(names, options),
              SizedBox(height: screenSize.height * 0.04),

              Builder(
                builder: (uiItemContext) {
                  final selectedOption = uiItemContext
                      .watch<SelectionCubit>()
                      .state;
                  return selectedOption == 0
                      ? _buildTxtField(uiItemContext)
                      : BlocBuilder<QuickListCubit, QuickListState>(
                          builder: (blocContext, state) {
                            switch (state) {
                              case QuickListLoadingState():
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              case QuickListLoadedState():
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    _buildDropMenu(state.list),
                                    IconButton(
                                      onPressed: () {
                                        if (selectedValue != null) {
                                          blocContext
                                              .read<MealsCubit>()
                                              .getMealsBy(
                                                options[selectedOption],
                                                selectedValue!,
                                              );
                                        }
                                      },
                                      icon: Icon(Icons.search),
                                    ),
                                  ],
                                );
                              case QuickListFailedState():
                                return Expanded(
                                  child: Center(child: MyText(state.msg)),
                                );
                            }
                          },
                        );
                },
              ),
              SizedBox(height: screenSize.height * 0.03),
              // show result
              BlocBuilder<MealsCubit, MealsState>(
                builder: (context, state) {
                  switch (state) {
                    case MealsInitialState():
                      return const MyText('nothing to show');
                    case MealsLoadingState():
                      return const CircularProgressIndicator();
                    case MealsLoadedState():
                      return ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (_, index) {
                          final meal = state.meals[index];
                          return ListTile(
                            title: MyText(meal.name),
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.mealDetails,
                              arguments: meal.id,
                            ),
                          );
                        },
                        separatorBuilder: (_, _) => const SizedBox(height: 6),
                        itemCount: state.meals.length,
                      );
                    case MealsFailedState():
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: MyText(state.msg),
                      );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildDropMenu(List list) {
    return Builder(
      builder: (context) {
        return DropdownMenu(
          width: screenSize.width * 0.75,
          enableFilter: true,
          onSelected: (value) {
            selectedValue = value;
          },
          dropdownMenuEntries: List.generate(
            list.length,
            (index) =>
                DropdownMenuEntry(value: list[index], label: list[index]),
          ),
        );
      },
    );
  }

  _buildTxtField(BuildContext context) {
    return Form(
      child: TextFormField(
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onChanged: (v) {
          context.read<MealsCubit>().getMealsBy(BY.letter, v);
        },
      ),
    );
  }

  _buildSelectionList(List<String> names, List<BY> options) {
    return SizedBox(
      height: screenSize.height * 0.05,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: names.length,
        itemBuilder: (context, index) {
          return BlocBuilder<SelectionCubit, int>(
            builder: (blocContext, state) {
              return _buildRadioIcon(
                name: names[index],
                val: options[index],
                selected: options[state],
                changed: (item) {
                  blocContext.read<SelectionCubit>().changeSelection(index);

                  item == BY.cat
                      ? blocContext
                            .read<QuickListCubit>()
                            .getCategoryQuickList()
                      : item == BY.area
                      ? blocContext.read<QuickListCubit>().getAreaQuickList()
                      : item == BY.ingredient
                      ? blocContext
                            .read<QuickListCubit>()
                            .getIngredientQuickList()
                      : null;
                },
              );
            },
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 20),
      ),
    );
  }

  _buildRadioIcon({
    required String name,
    required BY val,
    required BY selected,
    required void Function(BY? c) changed,
  }) {
    return Row(
      children: [
        Radio(
          value: val,
          groupValue: selected,
          onChanged: changed,
          activeColor: AppColors.orange,
        ),
        MyText(name),
      ],
    );
  }
}
