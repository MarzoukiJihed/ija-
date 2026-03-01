import 'package:flutter/material.dart';

class ECustomCurvedEdges extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start at bottom left
    path.lineTo(0, 20);

    // Curve from top-left to top-right
    path.quadraticBezierTo(
      size.width * 0.05, 0,
      size.width * 0.5, 0,
    );
    path.quadraticBezierTo(
      size.width * 0.95, 0,
      size.width, 20,
    );

    // Rest of the path
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
