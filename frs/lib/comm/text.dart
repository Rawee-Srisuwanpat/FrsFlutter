import 'package:flutter/material.dart';

class text extends StatelessWidget {
  const text({
    super.key,
    required this.msg,
    required this.color,
    this.weight,
    required this.size,
  });

  final String msg;
  final Color color;
  final FontWeight? weight;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Text(
      msg,
      style: TextStyle(
        color: color,
        fontWeight: weight,
        fontSize: size,
      ),
    );
  }
}
