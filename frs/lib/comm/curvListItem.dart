import 'package:flutter/material.dart';
import 'package:frs/comm/text.dart';

class CurvedListItem extends StatelessWidget {
  const CurvedListItem({
    super.key,
    required this.title,
    required this.color,
    required this.radius,
    required this.pLeft,
    required this.pTop,
    required this.pBottom,
    required this.tColor,
    required this.tSize,
    required this.tWeight,

    // this.nextColor,
  });

  final String title;
  final Color color;
  final double radius;
  final double pLeft;
  final double pTop;
  final double pBottom;
  final Color tColor;
  final double tSize;
  final FontWeight tWeight;
  // final Color nextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(radius),
        ),
      ),
      padding: EdgeInsets.only(
        left: pLeft,
        top: pTop,
        bottom: pBottom,
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            text(
              msg: title,
              color: tColor,
              size: tSize,
              weight: tWeight,
            )
          ]),
    );
  }
}
