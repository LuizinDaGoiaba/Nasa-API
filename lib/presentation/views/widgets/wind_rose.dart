import 'dart:math' as math;
import 'package:flutter/material.dart';

class WindRose extends StatelessWidget {
  final Map<String, num> frequencies; // ex: {"N":0.2,"NE":0.1,...}
  const WindRose({super.key, required this.frequencies});

  static const ordered = [
    'N','NNE','NE','ENE','E','ESE','SE','SSE','S','SSW','SW','WSW','W','WNW','NW','NNW'
  ];

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _WindRosePainter(frequencies),
      ),
    );
  }
}

class _WindRosePainter extends CustomPainter {
  final Map<String, num> freq;
  _WindRosePainter(this.freq);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width/2, size.height/2);
    final radius = math.min(size.width, size.height) / 2 * 0.9;
    final bg = Paint()..color = Colors.grey.withOpacity(0.1);
    canvas.drawCircle(c, radius, bg);

    final dirs = WindRose.ordered;
    final maxF = (freq.values.isEmpty) ? 1.0 : freq.values.reduce((a,b) => a>b?a:b).toDouble().clamp(0.0001, 1.0);

    final fill = Paint()..style = PaintingStyle.fill..color = Colors.blue.withOpacity(0.6);
    final stroke = Paint()..style = PaintingStyle.stroke..strokeWidth = 1..color = Colors.black26;

    for (int i=0; i<dirs.length; i++) {
      final dir = dirs[i];
      final f = (freq[dir] ?? 0).toDouble() / maxF;
      final angle = (i / dirs.length) * 2*math.pi;
      final sectorW = 2*math.pi / dirs.length * 0.85;

      final r = radius * f;
      final p = Path()
        ..moveTo(c.dx, c.dy)
        ..arcTo(Rect.fromCircle(center: c, radius: r), angle - sectorW/2, sectorW, false)
        ..close();
      canvas.drawPath(p, fill);
      canvas.drawPath(p, stroke);
    }

    // Marcadores cardeais
    final textPainter = (String t) {
      final tp = TextPainter(
        text: TextSpan(text: t, style: const TextStyle(fontSize: 10, color: Colors.black54)),
        textDirection: TextDirection.ltr,
      )..layout();
      return tp;
    };

    const labels = {'N':0.0,'E':math.pi/2,'S':math.pi,'W':3*math.pi/2};
    labels.forEach((t, ang) {
      final tp = textPainter(t);
      final off = Offset(
        c.dx + (radius + 8)*math.cos(ang) - tp.width/2,
        c.dy + (radius + 8)*math.sin(ang) - tp.height/2,
      );
      tp.paint(canvas, off);
    });
  }

  @override
  bool shouldRepaint(covariant _WindRosePainter oldDelegate) => oldDelegate.freq != freq;
}
