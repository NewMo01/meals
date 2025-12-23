import 'package:flutter/material.dart';
import 'presentation/general.dart';
import 'presentation/injection.dart';
import 'presentation/router.dart';

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    screenSize = MediaQuery.of(context).size;
    log.d('Width: ${screenSize.width} , Height: ${screenSize.height}');
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meals App',
      onGenerateRoute: MyRouter.setRoutes,
      initialRoute: AppRoutes.home,
      theme: ThemeData(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
