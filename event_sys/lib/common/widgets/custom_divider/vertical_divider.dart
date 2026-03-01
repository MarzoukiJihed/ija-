import 'package:flutter/material.dart';

class VerticalDividerWidget extends StatelessWidget {
  final double height;
  final double thickness;
  final Color color;
  final double padding;

  const VerticalDividerWidget({
    super.key,
    this.height = 50.0,
    this.thickness = 1,
    this.color = Colors.grey,
    this.padding = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: EdgeInsets.symmetric(horizontal: padding),
      width: thickness,
      color: color,
    );
  }
}
