import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'zeodium.dart';

const _ink = Color(0xFF14181F);
const _mute = Color(0xFF5B6470);
const _line = Color(0xFFE6E9EE);
const _soft = Color(0xFFF5F6F8);
const _space = Color(0xFF04060C);
const _teal = Color(0xFF6FD3D6);

// 한글 글꼴은 굵기마다 3MB 정도라, 랜딩은 세 굵기(400·700·900)만 쓴다.
TextStyle _t(double size,
        {FontWeight w = FontWeight.w400,
        Color color = _ink,
        double height = 1.5}) =>
    GoogleFonts.notoSansKr(
        fontSize: size, fontWeight: w, color: color, height: height);

void _requestLandingFonts() {
  for (final w in const [FontWeight.w400, FontWeight.w700, FontWeight.w900]) {
    GoogleFonts.notoSansKr(fontWeight: w);
  }
}

/// 피클 같은 흐름의 MAJA 랜딩: 큰 헤드라인과 떠 있는 캐릭터, 흐르는 칩,
/// 체질 카드, 어두운 제오디움 행성 섹션, 신뢰 카드, 자주 묻는 질문, 마무리 CTA.
class MajaLanding extends StatefulWidget {
  const MajaLanding({super.key, required this.onStart, required this.onConsult});

  final VoidCallback onStart;
  final VoidCallback onConsult;

  @override
  State<MajaLanding> createState() => _MajaLandingState();
}

class _MajaLandingState extends State<MajaLanding> {
  // 글꼴을 받기 전에 글자가 네모(□)로 보이지 않도록, 받은 뒤에 보여 준다.
  // 네트워크가 느려도 4초가 지나면 그냥 보여 준다.
  bool _fontsReady = false;

  @override
  void initState() {
    super.initState();
    _requestLandingFonts();
    GoogleFonts.pendingFonts()
        .timeout(const Duration(seconds: 4), onTimeout: () => const [])
        .catchError((_) => const <void>[])
        .whenComplete(() {
      if (mounted) setState(() => _fontsReady = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final onStart = widget.onStart;
    final onConsult = widget.onConsult;
    return Stack(
      children: [
        AnimatedOpacity(
          opacity: _fontsReady ? 1 : 0,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOut,
          child: _content(onStart, onConsult),
        ),
        if (!_fontsReady)
          const Positioned(
            top: 220,
            left: 0,
            right: 0,
            child: Center(child: ZeodiumPlanet(size: 120, faceSize: 30)),
          ),
      ],
    );
  }

  Widget _content(VoidCallback onStart, VoidCallback onConsult) {
    return Column(
      children: [
        _Hero(onStart: onStart, onConsult: onConsult),
        const _Marquee(),
        const _Types(),
        const _ZeodiumSection(),
        const _Trust(),
        const _Faq(),
        _FinalCta(onStart: onStart),
      ],
    );
  }
}

class _Wrap extends StatelessWidget {
  const _Wrap({required this.child, this.max = 1080});
  final Widget child;
  final double max;
  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: max),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: child,
          ),
        ),
      );
}

class _Pill extends StatelessWidget {
  const _Pill(this.label, {required this.onTap, this.filled = true});
  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final bg = filled ? _ink : Colors.transparent;
    final fg = filled ? Colors.white : _ink;
    return Material(
      color: bg,
      shape: StadiumBorder(
        side: BorderSide(color: filled ? bg : _line, width: 1.2),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          child: Text(label,
              style: _t(15, w: FontWeight.w700, color: fg, height: 1.2)),
        ),
      ),
    );
  }
}

// ── 1. 히어로 ─────────────────────────────────────────────────────────
class _Hero extends StatelessWidget {
  const _Hero({required this.onStart, required this.onConsult});
  final VoidCallback onStart;
  final VoidCallback onConsult;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = w < 640;
    final planet = narrow ? 150.0 : 210.0;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE9F3FB), Color(0xFFF7F1F8), Color(0xFFFDF4EA)],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 44),
          _Wrap(
            max: 760,
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: _line),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    for (final c in Constitution.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 3),
                        child: ConstitutionFace(c, size: 16),
                      ),
                    const SizedBox(width: 6),
                    Text('사상체질 웰니스, 마자',
                        style: _t(13, w: FontWeight.w700, color: _mute, height: 1.2)),
                  ]),
                ),
                const SizedBox(height: 20),
                Text(
                  '내 체질을 알고\n나답게 건강해지는\n체질 행성, 마자',
                  textAlign: TextAlign.center,
                  style: _t(narrow ? 34 : 52,
                      w: FontWeight.w900, height: 1.18),
                ),
                const SizedBox(height: 14),
                Text(
                  'AI와 체질전문 한의사가 내 체질을 분석하고,\n식단·운동·생활 습관까지 나에게 맞춰 알려드려요.',
                  textAlign: TextAlign.center,
                  style: _t(narrow ? 15 : 17, color: _mute, height: 1.6),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    _Pill('내 체질 분석 시작', onTap: onStart),
                    _Pill('AI 상담 받아보기', onTap: onConsult, filled: false),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: narrow ? 330 : 440,
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.hardEdge,
              children: [
                // 행성이 놓인 부드러운 언덕.
                Positioned(
                  bottom: narrow ? -220.0 : -320.0,
                  child: Container(
                    width: narrow ? 700 : 1400,
                    height: narrow ? 340 : 480,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        Color(0xFFFBEBDD),
                        Color(0xFFF6E2D2),
                      ]),
                    ),
                  ),
                ),
                ZeodiumPlanet(size: planet, faceSize: narrow ? 34 : 46),
                // 앞쪽에 크게 떠 있는 얼굴들.
                Positioned(
                  left: narrow ? -14 : w * 0.06,
                  bottom: narrow ? 40 : 64,
                  child: FloatingFace(Constitution.earth,
                      size: narrow ? 84 : 132, delay: 0.1),
                ),
                Positioned(
                  left: narrow ? 70 : w * 0.17,
                  bottom: narrow ? 14 : 24,
                  child: FloatingFace(Constitution.sky,
                      size: narrow ? 62 : 96, delay: 0.45),
                ),
                Positioned(
                  right: narrow ? -10 : w * 0.07,
                  bottom: narrow ? 34 : 56,
                  child: FloatingFace(Constitution.moon,
                      size: narrow ? 78 : 120, delay: 0.7),
                ),
                Positioned(
                  right: narrow ? 30 : w * 0.2,
                  top: narrow ? 16 : 30,
                  child: FloatingFace(Constitution.sun,
                      size: narrow ? 40 : 58, delay: 0.25, amplitude: 14),
                ),
                Positioned(
                  left: narrow ? 26 : w * 0.24,
                  top: narrow ? 30 : 46,
                  child: FloatingFace(Constitution.moon,
                      size: narrow ? 28 : 40, delay: 0.6, amplitude: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── 2. 흐르는 칩 ──────────────────────────────────────────────────────
class _Marquee extends StatefulWidget {
  const _Marquee();
  @override
  State<_Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<_Marquee>
    with SingleTickerProviderStateMixin {
  static const _items = [
    ('🔍', '내 체질을 분석해요'),
    ('🍚', '체질 식단을 알려줘요'),
    ('🏃', '맞는 운동을 골라줘요'),
    ('💬', 'AI 상담사와 이야기해요'),
    ('🛒', '체질 상품을 추천해요'),
    ('🌙', '쉬는 법까지 챙겨요'),
  ];
  static const _chipW = 230.0;
  static const _gap = 12.0;

  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 26))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _chip((String, String) it) => Container(
        width: _chipW,
        margin: const EdgeInsets.only(right: _gap),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: _line),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0F14181F), blurRadius: 10, offset: Offset(0, 4))
          ],
        ),
        alignment: Alignment.center,
        child: Text('${it.$1}  ${it.$2}',
            style: _t(15, w: FontWeight.w700, height: 1.2)),
      );

  @override
  Widget build(BuildContext context) {
    final setW = _items.length * (_chipW + _gap);
    final reduce = MediaQuery.of(context).disableAnimations;
    return Container(
      color: const Color(0xFFFDF4EA),
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: SizedBox(
        height: 50,
        child: ClipRect(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, child) => OverflowBox(
              alignment: Alignment.centerLeft,
              maxWidth: double.infinity,
              child: Transform.translate(
                offset: Offset(reduce ? 0 : -_c.value * setW, 0),
                child: child,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [for (var k = 0; k < 3; k++) ..._items.map(_chip)],
            ),
          ),
        ),
      ),
    );
  }
}

// ── 3. 네 체질 ────────────────────────────────────────────────────────
class _Types extends StatelessWidget {
  const _Types();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 980 ? 4 : (w >= 560 ? 2 : 1);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 72),
      child: _Wrap(
        child: Column(children: [
          Text('네 가지 체질,\n네 가지 나',
              textAlign: TextAlign.center,
              style: _t(w < 640 ? 30 : 40, w: FontWeight.w900, height: 1.2)),
          const SizedBox(height: 12),
          Text('사상체질은 태어날 때부터 가지고 있는 체질 유형이에요. 몸의 기질, 성격, 체형, 건강 특징을 함께 보고 네 가지로 나눠요.',
              textAlign: TextAlign.center,
              style: _t(15, color: _mute, height: 1.6)),
          const SizedBox(height: 32),
          LayoutBuilder(builder: (context, box) {
            const gap = 14.0;
            final cardW = (box.maxWidth - gap * (cols - 1)) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final c in Constitution.values)
                  SizedBox(width: cardW, child: _TypeCard(c)),
              ],
            );
          }),
        ]),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard(this.type);
  final Constitution type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
      decoration: BoxDecoration(
        color: type.color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: type.color.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FloatingFace(type, size: 64, delay: type.index * 0.2, amplitude: 4),
          const SizedBox(height: 18),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(type.name, style: _t(24, w: FontWeight.w900, height: 1.1)),
            const SizedBox(width: 8),
            Text(type.en,
                style: _t(13, w: FontWeight.w700, color: type.color, height: 1.6)),
          ]),
          const SizedBox(height: 6),
          Text(type.keyword,
              style: _t(14, w: FontWeight.w700, color: _mute, height: 1.4)),
          const SizedBox(height: 10),
          Text(type.summary, style: _t(14, color: _ink, height: 1.6)),
        ],
      ),
    );
  }
}

// ── 4. 제오디움 행성 ──────────────────────────────────────────────────
class _ZeodiumSection extends StatelessWidget {
  const _ZeodiumSection();

  static const _spaces = [
    '체질 명상관', '체질 운동관', '체질 사우나', '체질 식당', '티바 · 영양',
    '회복 라운지', '뷰티 랩', '체질 소리관', '체질 향방', '한방 상담소',
    '체질 숲길', 'MAJA 분석 랩', '토큰 거래소', '제오디움 몰',
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 900;
    final text = Column(
      crossAxisAlignment:
          wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text('ZEODIUM',
            style: _t(14, w: FontWeight.w700, color: _teal, height: 1.2)
                .copyWith(letterSpacing: 3)),
        const SizedBox(height: 10),
        Text('체질로 나를 알고,\n움직이고, 쉬는\n웰니스 행성',
            textAlign: wide ? TextAlign.left : TextAlign.center,
            style: _t(w < 640 ? 30 : 40,
                w: FontWeight.w900, color: Colors.white, height: 1.22)),
        const SizedBox(height: 14),
        Text(
          '행성 가운데 정원을 열네 개의 돔이 둘러싸고 있어요.\n'
          '내 체질에 맞춘 명상, 운동, 사우나, 식단을 하나씩 해 보고\n'
          '미션을 마치면 ZEO 토큰을 모아 몰에서 써요.',
          textAlign: wide ? TextAlign.left : TextAlign.center,
          style: _t(15, color: const Color(0xFFA9C3C8), height: 1.7),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            for (final s in _spaces)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0x14FFFFFF),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0x2EFFFFFF)),
                ),
                child: Text(s,
                    style: _t(13,
                        w: FontWeight.w700,
                        color: const Color(0xFFDCEFF1),
                        height: 1.2)),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Material(
          color: _teal,
          shape: const StadiumBorder(),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () => launchUrl(
              Uri.base.resolve('/zeodium/'),
              webOnlyWindowName: '_self',
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Text('행성에 착륙하기',
                  style: _t(15, w: FontWeight.w700, color: _space, height: 1.2)),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('ZEO는 앱 안에서 쓰는 포인트형 토큰이에요. 현금으로 바꾸거나 밖으로 보낼 수 없어요.',
            textAlign: wide ? TextAlign.left : TextAlign.center,
            style: _t(12, color: const Color(0xFF6F8A90), height: 1.5)),
      ],
    );
    final planet = ZeodiumPlanet(
        size: w < 640 ? 160 : 230, faceSize: w < 640 ? 36 : 50);

    return Container(
      width: double.infinity,
      color: _space,
      child: Stack(
        children: [
          const Positioned.fill(child: StarField(count: 140)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 80),
            child: _Wrap(
              child: wide
                  ? Row(children: [
                      Expanded(child: text),
                      const SizedBox(width: 24),
                      Expanded(child: Center(child: planet)),
                    ])
                  : Column(children: [
                      FittedBox(child: planet),
                      const SizedBox(height: 28),
                      text,
                    ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── 5. 신뢰 카드 ──────────────────────────────────────────────────────
class _Trust extends StatelessWidget {
  const _Trust();

  static const _cards = [
    (Icons.biotech_outlined, 'AI와 한의사', '최신 AI와 체질전문 한의사가\n내 체질을 정밀하게 분석해요'),
    (Icons.description_outlined, '무료 베이직 보고서', '사상체질 베이직 분석 보고서는\n무료로 볼 수 있어요'),
    (Icons.health_and_safety_outlined, '진단이 아닌 생활 안내', '마자는 생활 습관을 돕는 참고 정보예요.\n증상이 있으면 의료진과 상담하세요'),
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 860 ? 3 : 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 80, 0, 40),
      child: _Wrap(
        child: Column(children: [
          Text('나를 알아가는 모든 과정을\n믿을 수 있게',
              textAlign: TextAlign.center,
              style: _t(w < 640 ? 28 : 38, w: FontWeight.w900, height: 1.25)),
          const SizedBox(height: 32),
          LayoutBuilder(builder: (context, box) {
            const gap = 14.0;
            final cw = (box.maxWidth - gap * (cols - 1)) / cols;
            return Wrap(spacing: gap, runSpacing: gap, children: [
              for (final c in _cards)
                Container(
                  width: cw,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: _soft,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(c.$1, size: 30, color: _ink),
                      const SizedBox(height: 14),
                      Text(c.$2, style: _t(19, w: FontWeight.w900, height: 1.3)),
                      const SizedBox(height: 6),
                      Text(c.$3, style: _t(14, color: _mute, height: 1.6)),
                    ],
                  ),
                ),
            ]);
          }),
        ]),
      ),
    );
  }
}

// ── 6. 자주 묻는 질문 ─────────────────────────────────────────────────
class _Faq extends StatelessWidget {
  const _Faq();

  static const _qa = [
    (
      '사상체질이 뭔가요?',
      '사상체질은 태어날 때부터 가지고 있는 체질 유형이에요. 몸의 기질, 성격, 체형, 건강 특징을 종합해 태양인·태음인·소양인·소음인 네 가지로 나눠요.'
    ),
    (
      '체질 분석은 무료인가요?',
      '네, 사상체질 베이직 분석 보고서는 무료로 볼 수 있어요. 건강 특성과 맞춤 추천이 담긴 프리미엄 건강 보고서도 따로 있어요.'
    ),
    (
      'AI 상담은 어떤 걸 물어볼 수 있나요?',
      '내 체질 결과 해설, 체질에 맞는 음식과 운동, 생활 습관, 스토어 상품 추천을 물어볼 수 있어요. 진단이나 처방은 하지 않으니, 증상이 있으면 의료진과 상담하세요.'
    ),
    (
      '제오디움 행성은 뭔가요?',
      '체질에 맞춘 명상·운동·사우나·식단을 해 보는 마자의 웰니스 행성이에요. 미션을 마치면 앱 안에서 쓰는 ZEO 토큰을 받아요. 홈의 \'행성에 착륙하기\'를 누르면 들어갈 수 있어요.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: _Wrap(
        max: 760,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('자주 묻는 질문', style: _t(26, w: FontWeight.w900, height: 1.3)),
            const SizedBox(height: 12),
            for (final q in _qa)
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: Container(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: _line)),
                  ),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    childrenPadding: const EdgeInsets.only(bottom: 18),
                    iconColor: _ink,
                    collapsedIconColor: _mute,
                    title: Text(q.$1,
                        style: _t(16, w: FontWeight.w700, height: 1.4)),
                    expandedAlignment: Alignment.centerLeft,
                    children: [
                      Text(q.$2, style: _t(15, color: _mute, height: 1.7)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── 7. 마무리 CTA ─────────────────────────────────────────────────────
class _FinalCta extends StatelessWidget {
  const _FinalCta({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 40, 0, 88),
      child: _Wrap(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(36),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFE9F3FB), Color(0xFFFDF4EA)],
            ),
          ),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final c in Constitution.values)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FloatingFace(c,
                        size: w < 640 ? 44 : 56,
                        delay: c.index * 0.25,
                        amplitude: 6),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text('지금 나만의 체질을\n만나보세요',
                textAlign: TextAlign.center,
                style: _t(w < 640 ? 28 : 38, w: FontWeight.w900, height: 1.25)),
            const SizedBox(height: 12),
            Text('체질 검사로 새로운 나를 발견하고,\n건강한 삶을 디자인해 보세요.',
                textAlign: TextAlign.center,
                style: _t(15, color: _mute, height: 1.6)),
            const SizedBox(height: 22),
            _Pill('내 체질 분석 시작', onTap: onStart),
          ]),
        ),
      ),
    );
  }
}
