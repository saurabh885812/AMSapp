import 'package:flutter/material.dart';

class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    // Start from top-left
    path.lineTo(0, size.height - 10);

    // 👇 Control point ko upar shift karo (negative offset)
    var controlPoint = Offset(size.width / 2, size.height - 180);
    var endPoint = Offset(size.width, size.height - 10);

    path.quadraticBezierTo(
      controlPoint.dx,
      controlPoint.dy,
      endPoint.dx,
      endPoint.dy,
    );

    // Complete rectangle
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
