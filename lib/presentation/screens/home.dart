import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/internet_cubit.dart';
import '../../logic/cubit/selection_cubit.dart';
import '../general.dart';
import '../widgets/text.dart';
import 'package:svg_flutter/svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCubit, InternetState>(
      builder: (internetContext, state) {
        switch (state) {
          case InternetCheckState():
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case InternetConnectedState():
            return BlocBuilder<SelectionCubit, int>(
              builder: (builderContext, state) {
                return _buildContent(builderContext, state);
              },
            );
          case InternetDisconnectedState():
            return Scaffold(
              body: Center(
                child: MyText(
                  state.msg,
                  family: AppFontFamilies.inriaSans,
                  weight: FontWeight.bold,
                  size: 26,
                ),
              ),
            );
        }
      },
    );
  }

  _buildContent(BuildContext builderContext, state) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        onTap: (index) => {
          builderContext.read<SelectionCubit>().changeSelection(index),
        },
        index: state,
        backgroundColor: Colors.transparent,

        items: [
          SvgPicture.asset(AppVectors.homeBottomIcon),
          SvgPicture.asset(AppVectors.searchBottomIcon),
          SvgPicture.asset(AppVectors.ingredientsBottomIcon),
        ],
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: homeScreenPages[builderContext.read<SelectionCubit>().state],
        ),
      ),
    );
  }
}
