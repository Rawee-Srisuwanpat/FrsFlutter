import 'package:flutter/material.dart';

class elevatedButton extends StatelessWidget {
  const elevatedButton({
    super.key,
    required this.text,
    required this.event,
    required this.color,
    required this.fSize,
    required this.bColor,
    required this.radius,
  });

  final String text;
  final event;
  final Color color;
  final double fSize;
  final Color bColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: event,
      style: ElevatedButton.styleFrom(
        backgroundColor: bColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: fSize,
        ),
      ),
    );
  }
}
