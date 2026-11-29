import 'package:flutter/material.dart';

/// Soft blue gradient background with faint medical icons and bottom waves,
/// matching the new CareLink design. Wrap a screen's body with this.
class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Gradient
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFDCEBFF),
                Color(0xFFEBF4FF),
                Color(0xFFF7FBFF),
              ],
            ),
          ),
        ),

        // 2. Faint decorative icons (top right)
        const Positioned(
          top: 36,
          right: 20,
          child: IgnorePointer(
            child: Icon(Icons.add, size: 72, color: Color(0x1F2F80ED)),
          ),
        ),
        const Positioned(
          top: 90,
          right: 90,
          child: IgnorePointer(
            child: Icon(Icons.monitor_heart_outlined,
                size: 56, color: Color(0x1A2F80ED)),
          ),
        ),

        // 3. Bottom waves
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 190,
          child: IgnorePointer(
            child: CustomPaint(painter: _WavePainter()),
          ),
        ),

        // 4. Screen content
        child,
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final back = Path()
      ..moveTo(0, h * 0.40)
      ..quadraticBezierTo(w * 0.25, h * 0.05, w * 0.55, h * 0.40)
      ..quadraticBezierTo(w * 0.80, h * 0.65, w, h * 0.30)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(back, Paint()..color = const Color(0x66BFDDFA));

    final front = Path()
      ..moveTo(0, h * 0.65)
      ..quadraticBezierTo(w * 0.30, h * 0.35, w * 0.60, h * 0.70)
      ..quadraticBezierTo(w * 0.85, h * 0.95, w, h * 0.60)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(front, Paint()..color = const Color(0x99A9D0F7));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
