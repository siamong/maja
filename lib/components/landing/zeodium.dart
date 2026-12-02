import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// 네 체질. ZEODIUM 아티팩트의 체질 아이콘과 같은 키·색을 쓴다.
enum Constitution { sky, earth, sun, moon }

extension ConstitutionInfo on Constitution {
  String get name => const {
        Constitution.sky: '태양인',
        Constitution.earth: '태음인',
        Constitution.sun: '소양인',
        Constitution.moon: '소음인',
      }[this]!;

  String get en => const {
        Constitution.sky: 'SKY',
        Constitution.earth: 'EARTH',
        Constitution.sun: 'SUN',
        Constitution.moon: 'MOON',
      }[this]!;

  String get keyword => const {
        Constitution.sky: '균형 · 고요',
        Constitution.earth: '순환 · 활력',
        Constitution.sun: '집중 · 조절',
        Constitution.moon: '온기 · 안정',
      }[this]!;

  String get summary => const {
        Constitution.sky: '기운이 위로 오르기 쉬워, 하체를 단단히 하고 마음을 가라앉히는 생활이 잘 맞아요.',
        Constitution.earth: '몸에 쌓아 두기 쉬워, 땀이 날 만큼 꾸준히 움직이며 순환을 돕는 게 좋아요.',
        Constitution.sun: '열이 위로 몰리기 쉬워, 시원한 음식과 길게 내쉬는 호흡으로 열을 식혀요.',
        Constitution.moon: '소화 기운이 약한 편이라, 따뜻하게 익힌 음식과 무리 없는 운동이 잘 맞아요.',
      }[this]!;

  Color get color => const {
        Constitution.sky: Color(0xFFFFA500),
        Constitution.earth: Color(0xFF009D10),
        Constitution.sun: Color(0xFFFF0000),
        Constitution.moon: Color(0xFF008CFF),
      }[this]!;

  String get hex => const {
        Constitution.sky: '#FFA500',
        Constitution.earth: '#009D10',
        Constitution.sun: '#FF0000',
        Constitution.moon: '#008CFF',
      }[this]!;
}

/// 체질 얼굴 아이콘: 체질색 원 안의 흰 얼굴, 웃는 눈과 입.
/// ZEODIUM 아티팩트의 아이콘 SVG를 그대로 옮겼다.
class ConstitutionFace extends StatelessWidget {
  const ConstitutionFace(this.type, {super.key, this.size = 48});

  final Constitution type;
  final double size;

  static String svg(String c) {
    final s =
        'stroke-width="3" stroke-linecap="round" stroke="$c" fill="none"';
    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="26 25 149 149">'
        '<circle cx="100.5" cy="99.5" r="73" fill="$c" stroke-width="3" stroke="$c"/>'
        '<circle cx="100.5" cy="99.5" r="41" fill="white" stroke-width="3" stroke="$c"/>'
        '<path d="M80 92L85.5858 86.4142C86.3668 85.6332 87.6332 85.6332 88.4142 86.4142L94 92" $s/>'
        '<path d="M107 92L112.586 86.4142C113.367 85.6332 114.633 85.6332 115.414 86.4142L121 92" $s/>'
        '<path d="M82 111L90.7896 116.226C96.7742 119.785 104.226 119.785 110.21 116.226L119 111" $s/>'
        '</svg>';
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: SvgPicture.string(
          svg(type.hex),
          width: size,
          height: size,
          semanticsLabel: '${type.name} 얼굴',
        ),
      );
}

const _ringTilt = -0.25;

/// 제오디움 행성: 청록 구체, 기울어진 고리, 고리를 따라 도는 네 체질 얼굴.
class ZeodiumPlanet extends StatefulWidget {
  const ZeodiumPlanet({super.key, this.size = 220, this.faceSize = 44});

  /// 행성 지름.
  final double size;
  final double faceSize;

  @override
  State<ZeodiumPlanet> createState() => _ZeodiumPlanetState();
}

class _ZeodiumPlanetState extends State<ZeodiumPlanet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.size / 2;
    final rx = r * 1.7;
    final ry = r * 0.38;
    final w = rx * 2 + widget.faceSize + 8;
    final h = widget.size + widget.faceSize + ry;
    final reduce = MediaQuery.of(context).disableAnimations;

    return SizedBox(
      width: w,
      height: h,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = reduce ? 0.1 : _c.value;
          final faces = <({Constitution type, Offset pos, bool front})>[];
          for (final type in Constitution.values) {
            final a = t * 2 * math.pi + type.index * math.pi / 2;
            final x = math.cos(a) * rx;
            final y = math.sin(a) * ry;
            final pos = Offset(
              x * math.cos(_ringTilt) - y * math.sin(_ringTilt),
              x * math.sin(_ringTilt) + y * math.cos(_ringTilt),
            );
            faces.add((type: type, pos: pos, front: math.sin(a) > 0));
          }
          Widget face(({Constitution type, Offset pos, bool front}) f) {
            final s = widget.faceSize * (f.front ? 1.0 : 0.82);
            return Positioned(
              left: w / 2 + f.pos.dx - s / 2,
              top: h / 2 + f.pos.dy - s / 2,
              child: Opacity(
                opacity: f.front ? 1 : 0.75,
                child: ConstitutionFace(f.type, size: s),
              ),
            );
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _PlanetPainter(r, back: true)),
              ),
              ...faces.where((f) => !f.front).map(face),
              Positioned.fill(
                child: CustomPaint(painter: _PlanetPainter(r, back: false)),
              ),
              ...faces.where((f) => f.front).map(face),
            ],
          );
        },
      ),
    );
  }
}

class _PlanetPainter extends CustomPainter {
  _PlanetPainter(this.r, {required this.back});

  final double r;
  final bool back;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(2, r * 0.035)
      ..color = const Color(0x8C6FD3D6);
    final ringRect =
        Rect.fromCenter(center: Offset.zero, width: r * 3.4, height: r * 0.76);

    void drawRing(double start) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(_ringTilt);
      canvas.drawArc(ringRect, start, math.pi, false, ring);
      canvas.restore();
    }

    if (back) {
      canvas.drawCircle(
        c,
        r * 1.3,
        Paint()
          ..shader = RadialGradient(colors: const [
            Color(0x336FD3D6),
            Color(0x006FD3D6),
          ]).createShader(Rect.fromCircle(center: c, radius: r * 1.3)),
      );
      drawRing(math.pi);
      return;
    }

    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.4),
          radius: 1.0,
          colors: [Color(0xFF9FE6E3), Color(0xFF2A7C80), Color(0xFF0B2A30)],
          stops: [0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    // 표면의 옅은 띠.
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)));
    final band = Paint()..color = const Color(0x1AFFFFFF);
    for (final dy in [-0.35, 0.1, 0.5]) {
      canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(0, r * dy), width: r * 2.4, height: r * 0.16),
        band,
      );
    }
    canvas.restore();
    drawRing(0);
  }

  @override
  bool shouldRepaint(covariant _PlanetPainter old) =>
      old.r != r || old.back != back;
}

/// 둥실둥실 떠 있는 체질 얼굴.
class FloatingFace extends StatefulWidget {
  const FloatingFace(this.type,
      {super.key, this.size = 72, this.delay = 0, this.amplitude = 10});

  final Constitution type;
  final double size;
  final double delay;
  final double amplitude;

  @override
  State<FloatingFace> createState() => _FloatingFaceState();
}

class _FloatingFaceState extends State<FloatingFace>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final p = (_c.value + widget.delay) * 2 * math.pi;
        return Transform.translate(
          offset: Offset(0, reduce ? 0 : math.sin(p) * widget.amplitude),
          child: Transform.rotate(
            angle: reduce ? 0 : math.sin(p + 1) * 0.06,
            child: child,
          ),
        );
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.type.color.withValues(alpha: 0.28),
              blurRadius: widget.size * 0.35,
              offset: Offset(0, widget.size * 0.12),
            ),
          ],
        ),
        child: ConstitutionFace(widget.type, size: widget.size),
      ),
    );
  }
}

/// 밤하늘 별.
class StarField extends StatelessWidget {
  const StarField({super.key, this.count = 90});
  final int count;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _StarPainter(count), size: Size.infinite);
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.count);
  final int count;

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(84);
    final p = Paint();
    for (var i = 0; i < count; i++) {
      p.color = Colors.white.withValues(alpha: 0.25 + rnd.nextDouble() * 0.6);
      canvas.drawCircle(
        Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
        0.6 + rnd.nextDouble() * 1.3,
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter old) => old.count != count;
}
