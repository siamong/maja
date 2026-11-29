import 'dart:math' as math;

import 'package:flutter/material.dart';

/// MAJA constitution colours (사상체질), shared by the redesign screens.
class ConstitutionColors {
  static const taeyang = Color(0xFFFF8A00); // 태양인
  static const taeeum = Color(0xFF0E9F4D); // 태음인
  static const soyang = Color(0xFFF0342F); // 소양인
  static const soeum = Color(0xFF1E7BFF); // 소음인
  static const ink = Color(0xFF14181F);

  /// Colour for a constitution name such as "한태양인", "열소양인", "소음인".
  static Color of(String? name) {
    final n = name ?? '';
    if (n.contains('태양')) return taeyang;
    if (n.contains('태음')) return taeeum;
    if (n.contains('소양')) return soyang;
    if (n.contains('소음')) return soeum;
    return ink;
  }
}

/// Four-colour circle with a marker that searches across the quadrants:
/// the "finding your place on the constitution map" loading animation.
class ConstitutionDial extends StatefulWidget {
  const ConstitutionDial({super.key, this.size = 180});

  final double size;

  @override
  State<ConstitutionDial> createState() => _ConstitutionDialState();
}

class _ConstitutionDialState extends State<ConstitutionDial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  // Marker stops (fractions of the dial), one per quadrant, then back.
  static const _stops = <Offset>[
    Offset(0.28, 0.30),
    Offset(0.70, 0.28),
    Offset(0.30, 0.70),
    Offset(0.68, 0.66),
  ];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Offset _markerAt(double t) {
    final seg = t * _stops.length;
    final i = seg.floor() % _stops.length;
    final f = Curves.easeInOut.transform(seg - seg.floor());
    final a = _stops[i];
    final b = _stops[(i + 1) % _stops.length];
    return Offset.lerp(a, b, f)!;
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return SizedBox(
      width: s,
      height: s,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final p = _markerAt(reduceMotion ? 0.9 : _c.value);
          final pulse = reduceMotion ? 1.0 : 1 + 0.08 * math.sin(_c.value * math.pi * 8);
          return Stack(
            children: [
              ClipOval(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 3,
                  crossAxisSpacing: 3,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: const [
                    ColoredBox(color: ConstitutionColors.taeyang),
                    ColoredBox(color: ConstitutionColors.taeeum),
                    ColoredBox(color: ConstitutionColors.soyang),
                    ColoredBox(color: ConstitutionColors.soeum),
                  ],
                ),
              ),
              Positioned(
                left: p.dx * s - 12,
                top: p.dy * s - 12,
                child: Transform.scale(
                  scale: pulse,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: ConstitutionColors.ink, width: 5),
                      boxShadow: const [
                        BoxShadow(color: Color(0x33000000), blurRadius: 8, offset: Offset(0, 3)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
