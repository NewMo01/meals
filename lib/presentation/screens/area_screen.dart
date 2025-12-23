import 'package:flutter/widgets.dart';
import '../widgets/text.dart';

class AreaScreen extends StatelessWidget {
  const AreaScreen({super.key, required this.area});

  final String area;

  @override
  Widget build(BuildContext context) {
    return Center(child: MyText(area),);
  }
}
