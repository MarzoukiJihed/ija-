import 'package:flutter/material.dart';

class TicketPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final Paint borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw ticket shape
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final RRect rRect = RRect.fromRectAndRadius(rect, const Radius.circular(20));
    canvas.drawRRect(rRect, paint);
    canvas.drawRRect(rRect, borderPaint);

    // Draw dashed separator
    const double dashWidth = 5, dashSpace = 5;
    double startX = 0;
    final double centerY = size.height / 2;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, centerY),
        Offset(startX + dashWidth, centerY),
        borderPaint,
      );
      startX += dashWidth + dashSpace;
    }

    // Draw text
    final TextPainter titlePainter = TextPainter(
      text: const TextSpan(
        text: "🎟️ Event Ticket",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    titlePainter.paint(canvas, Offset(size.width / 2 - titlePainter.width / 2, 20));

    final TextPainter detailsPainter = TextPainter(
      text: const TextSpan(
        text: "Event: Concert Night\nDate: Feb 4, 2025\nTime: 7:00 PM\nSeat: Row 5, Seat 12",
        style: TextStyle(fontSize: 16, color: Colors.black),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    detailsPainter.paint(canvas, Offset(20, 60));
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
