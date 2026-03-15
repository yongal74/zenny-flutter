import 'dart:math';
import 'package:flutter/material.dart';

class OutfitDef {
  final String id, name, emoji;
  final List<Color> colors;
  const OutfitDef({required this.id, required this.name, required this.emoji, required this.colors});
}

const List<OutfitDef> kOutfits = [
  OutfitDef(id: 'sakura',  name: 'Sakura Bloom',  emoji: '🌸', colors: [Color(0xFFFF85A1), Color(0xFFFFB3C6)]),
  OutfitDef(id: 'thunder', name: 'Thunder Strike', emoji: '⚡', colors: [Color(0xFFFFD166), Color(0xFFFFA500)]),
  OutfitDef(id: 'rainbow', name: 'Rainbow Aura',   emoji: '🌈', colors: [Color(0xFF7C5CFC), Color(0xFF00D4C8)]),
  OutfitDef(id: 'ice',     name: 'Ice Crystal',    emoji: '❄️', colors: [Color(0xFFADE8F4), Color(0xFF90E0EF)]),
  OutfitDef(id: 'fire',    name: 'Flame Spirit',   emoji: '🔥', colors: [Color(0xFFFF6B35), Color(0xFFFFD166)]),
];

class AccessoryDef {
  final String id, name, emoji;
  final Color color;
  const AccessoryDef({required this.id, required this.name, required this.emoji, required this.color});
}

const List<AccessoryDef> kAccessories = [
  AccessoryDef(id: 'crown', name: 'Golden Crown',  emoji: '👑', color: Color(0xFFFFD700)),
  AccessoryDef(id: 'bow',   name: 'Ribbon Bow',    emoji: '🎀', color: Color(0xFFFF85A1)),
  AccessoryDef(id: 'star',  name: 'Star Halo',     emoji: '⭐', color: Color(0xFFFFE566)),
  AccessoryDef(id: 'leaf',  name: 'Leaf Crown',    emoji: '🍃', color: Color(0xFF81C784)),
  AccessoryDef(id: 'luna',  name: 'Luna Crescent', emoji: '🌙', color: Color(0xFFB0C4DE)),
];

class OutfitAura extends StatefulWidget {
  final String outfitId;
  final double size;
  const OutfitAura({required this.outfitId, required this.size, super.key});
  @override
  State<OutfitAura> createState() => _OutfitAuraState();
}

class _OutfitAuraState extends State<OutfitAura> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => CustomPaint(
      size: Size(widget.size, widget.size),
      painter: _AuraPainter(outfitId: widget.outfitId, size: widget.size, t: _ctrl.value),
    ),
  );
}

class _AuraPainter extends CustomPainter {
  final String outfitId;
  final double size, t;
  _AuraPainter({required this.outfitId, required this.size, required this.t});

  @override
  void paint(Canvas canvas, Size sz) {
    final cx = sz.width / 2, cy = sz.height / 2, r = size / 2 * 0.88;
    switch (outfitId) {
      case 'sakura':  _sakura(canvas, cx, cy, r); break;
      case 'thunder': _thunder(canvas, cx, cy, r); break;
      case 'rainbow': _rainbow(canvas, cx, cy, r); break;
      case 'ice':     _ice(canvas, cx, cy, r); break;
      case 'fire':    _fire(canvas, cx, cy, r); break;
    }
  }

  void _sakura(Canvas canvas, double cx, double cy, double r) {
    final p = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < 8; i++) {
      final a = 2 * pi * i / 8 + t * 2 * pi;
      final px = cx + (r + 14) * cos(a), py = cy + (r + 14) * sin(a);
      p.color = (i.isEven ? const Color(0xFFFF85A1) : const Color(0xFFFFB3C6)).withOpacity(0.8);
      final path = Path()
        ..moveTo(px, py - 8)..cubicTo(px + 6, py - 4, px + 6, py + 4, px, py + 8)
        ..cubicTo(px - 6, py + 4, px - 6, py - 4, px, py - 8);
      canvas.drawPath(path, p);
    }
    p..style = PaintingStyle.stroke..strokeWidth = 2..color = const Color(0xFFFF85A1).withOpacity(0.4);
    canvas.drawCircle(Offset(cx, cy), r + 6, p);
  }

  void _thunder(Canvas canvas, double cx, double cy, double r) {
    final p = Paint()..style = PaintingStyle.stroke..strokeWidth = 2.2..strokeCap = StrokeCap.round;
    final rand = Random(77);
    for (int i = 0; i < 6; i++) {
      final a = 2 * pi * i / 6 + t * pi;
      p.color = (i.isEven ? const Color(0xFFFFD166) : const Color(0xFFFFA500)).withOpacity(0.9);
      final x1 = cx + r * cos(a), y1 = cy + r * sin(a);
      final x2 = cx + (r + 20) * cos(a + 0.18), y2 = cy + (r + 20) * sin(a + 0.18);
      final xm = (x1 + x2) / 2 + (rand.nextDouble() - 0.5) * 10;
      final ym = (y1 + y2) / 2 + (rand.nextDouble() - 0.5) * 10;
      canvas.drawPath(Path()..moveTo(x1, y1)..lineTo(xm, ym)..lineTo(x2, y2), p);
    }
  }

  void _rainbow(Canvas canvas, double cx, double cy, double r) {
    canvas.drawCircle(Offset(cx, cy), r + 10, Paint()
      ..style = PaintingStyle.stroke..strokeWidth = 6
      ..shader = SweepGradient(
        colors: const [Color(0xFF7C5CFC), Color(0xFF00D4C8), Color(0xFFFFD166), Color(0xFFFF85A1), Color(0xFF7C5CFC)],
        transform: GradientRotation(t * 2 * pi),
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r + 10)));
  }

  void _ice(Canvas canvas, double cx, double cy, double r) {
    final p = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.5..color = const Color(0xFFADE8F4).withOpacity(0.85);
    for (int i = 0; i < 6; i++) {
      final a = pi * i / 6 + t * pi / 6;
      final x1 = cx + (r + 4) * cos(a), y1 = cy + (r + 4) * sin(a);
      final x2 = cx + (r + 24) * cos(a), y2 = cy + (r + 24) * sin(a);
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), p);
      for (final br in [-pi / 5, pi / 5]) {
        final mx = (x1 + x2) / 2, my = (y1 + y2) / 2;
        canvas.drawLine(Offset(mx, my), Offset(mx + 7 * cos(a + br), my + 7 * sin(a + br)), p);
      }
    }
  }

  void _fire(Canvas canvas, double cx, double cy, double r) {
    final p = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < 12; i++) {
      final a = 2 * pi * i / 12 + t * 2 * pi;
      final h = 14.0 + 6.0 * sin(t * 2 * pi * 3 + i);
      p.color = (i % 3 == 0 ? const Color(0xFFFFD166) : const Color(0xFFFF6B35)).withOpacity(0.78);
      canvas.save();
      canvas.translate(cx + r * cos(a), cy + r * sin(a));
      canvas.rotate(a + pi / 2);
      canvas.drawPath(Path()..moveTo(-5, 0)..quadraticBezierTo(0, -h, 5, 0)..close(), p);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_AuraPainter old) => old.t != t;
}

class AccessoryOverlay extends StatelessWidget {
  final String accessoryId;
  final double charSize;
  const AccessoryOverlay({required this.accessoryId, required this.charSize, super.key});

  @override
  Widget build(BuildContext context) {
    final s = charSize * 0.32;
    return Positioned(
      top: charSize * 0.01,
      left: 0, right: 0,
      child: Center(child: CustomPaint(size: Size(s, s), painter: _AccPainter(id: accessoryId, size: s))),
    );
  }
}

class _AccPainter extends CustomPainter {
  final String id;
  final double size;
  _AccPainter({required this.id, required this.size});

  @override
  void paint(Canvas canvas, Size sz) {
    final cx = sz.width / 2, cy = sz.height / 2, w = sz.width;
    final p = Paint()..style = PaintingStyle.fill;
    switch (id) {
      case 'crown': _crown(canvas, cx, cy, w, p); break;
      case 'bow':   _bow(canvas, cx, cy, w, p); break;
      case 'star':  _starHalo(canvas, cx, cy, w, p); break;
      case 'leaf':  _leafCrown(canvas, cx, cy, w, p); break;
      case 'luna':  _luna(canvas, cx, cy, w, p); break;
    }
  }

  void _crown(Canvas canvas, double cx, double cy, double w, Paint p) {
    final h = w * 0.5, base = cy + h * 0.25;
    p.color = const Color(0xFFFFD700);
    final path = Path()
      ..moveTo(cx - w / 2, base)..lineTo(cx - w / 2, cy - h * 0.05)
      ..lineTo(cx - w * 0.14, cy - h * 0.65)..lineTo(cx, cy - h)
      ..lineTo(cx + w * 0.14, cy - h * 0.65)..lineTo(cx + w / 2, cy - h * 0.05)
      ..lineTo(cx + w / 2, base)..close();
    canvas.drawPath(path, p);
    for (final jx in [cx - w * 0.27, cx, cx + w * 0.27]) {
      p.color = const Color(0xFFFF85A1);
      canvas.drawCircle(Offset(jx, base - 8), 5, p);
    }
    p..style = PaintingStyle.stroke..color = const Color(0xFFB8860B)..strokeWidth = 1.5;
    canvas.drawPath(path, p);
  }

  void _bow(Canvas canvas, double cx, double cy, double w, Paint p) {
    p..color = const Color(0xFFFF85A1);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - w * 0.24, cy), width: w * 0.4, height: w * 0.25), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx + w * 0.24, cy), width: w * 0.4, height: w * 0.25), p);
    p.color = const Color(0xFFFF4D8B);
    canvas.drawCircle(Offset(cx, cy), w * 0.1, p);
  }

  void _starHalo(Canvas canvas, double cx, double cy, double w, Paint p) {
    for (int i = 0; i < 5; i++) {
      final a = 2 * pi * i / 5 - pi / 2;
      _star(canvas, cx + w * 0.4 * cos(a), cy + w * 0.25 * sin(a), w * 0.12, p);
    }
    p..style = PaintingStyle.stroke..color = const Color(0xFFFFE566).withOpacity(0.4)..strokeWidth = 1.5;
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: w * 0.84, height: w * 0.54), p);
  }

  void _star(Canvas canvas, double cx, double cy, double r, Paint p) {
    p..style = PaintingStyle.fill..color = const Color(0xFFFFE566);
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final a = pi * i / 5 - pi / 2;
      final rad = i.isEven ? r : r * 0.45;
      i == 0 ? path.moveTo(cx + rad * cos(a), cy + rad * sin(a)) : path.lineTo(cx + rad * cos(a), cy + rad * sin(a));
    }
    canvas.drawPath(path..close(), p);
  }

  void _leafCrown(Canvas canvas, double cx, double cy, double w, Paint p) {
    final pts = [
      [cx - w * 0.36, cy + w * 0.03, -0.7], [cx - w * 0.18, cy - w * 0.18, -0.3],
      [cx, cy - w * 0.25, 0.0], [cx + w * 0.18, cy - w * 0.18, 0.3], [cx + w * 0.36, cy + w * 0.03, 0.7],
    ];
    for (final pt in pts) {
      canvas.save();
      canvas.translate(pt[0], pt[1]);
      canvas.rotate(pt[2]);
      p..style = PaintingStyle.fill..color = const Color(0xFF81C784);
      final path = Path()
        ..moveTo(0, -w * 0.13)..cubicTo(w * 0.07, -w * 0.065, w * 0.07, w * 0.065, 0, w * 0.13)
        ..cubicTo(-w * 0.07, w * 0.065, -w * 0.07, -w * 0.065, 0, -w * 0.13);
      canvas.drawPath(path, p);
      p..style = PaintingStyle.stroke..color = const Color(0xFF388E3C)..strokeWidth = 1;
      canvas.drawLine(Offset(0, -w * 0.1), Offset(0, w * 0.1), p);
      canvas.restore();
    }
  }

  void _luna(Canvas canvas, double cx, double cy, double w, Paint p) {
    p.color = const Color(0xFFB0C4DE);
    final outer = Path()..addOval(Rect.fromCenter(center: Offset(cx, cy), width: w * 0.72, height: w * 0.72));
    final inner = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.13, cy - w * 0.04), width: w * 0.56, height: w * 0.56));
    canvas.drawPath(Path.combine(PathOperation.difference, outer, inner), p);
    for (final pos in [[cx + w * 0.33, cy - w * 0.26], [cx + w * 0.39, cy + w * 0.06], [cx + w * 0.22, cy + w * 0.24]]) {
      _star(canvas, pos[0], pos[1], w * 0.07, p);
    }
  }

  @override
  bool shouldRepaint(_AccPainter old) => false;
}
