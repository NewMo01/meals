import 'package:flutter/widgets.dart';
import '../general.dart';

final class MyText extends StatelessWidget {
  final String txt;
  final double? size;
  final Color? color;
  final FontWeight? weight;
  final String family;
  final int? lines;
  final TextOverflow? overflow;
  final TextAlign? align;

  const MyText(
    this.txt, {
    super.key,
    this.size,
    this.color,
    this.weight,
    this.family = AppFontFamilies.inriaSans,
    this.lines,
    this.overflow,
    this.align,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      maxLines: lines,
      overflow: overflow,
      textAlign: align,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontWeight: weight,
        fontFamily: family,
      ),
    );
  }
}
