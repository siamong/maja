import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/components/constitution_dial.dart';

/// Home first screen (redesign step 4): title, the four-constitution map and
/// one start button, replacing the old hero card and the small icon row.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key, required this.onStart});

  final Future<void> Function() onStart;

  static const _tiles = <(String, String, Color)>[
    ('태양인', '폐가 크고 간이 작음\n진취적이고 추진력 강함', ConstitutionColors.taeyang),
    ('태음인', '간이 크고 폐가 작음\n꾸준하고 차분함', ConstitutionColors.taeeum),
    ('소양인', '비위가 크고 신장이 작음\n열이 많고 민첩함', ConstitutionColors.soyang),
    ('소음인', '신장이 크고 비위가 작음\n몸이 차고 섬세함', ConstitutionColors.soeum),
  ];

  @override
  Widget build(BuildContext context) {
    const ink = ConstitutionColors.ink;
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '3분이면 찾는\n나의 체질 자리',
                style: GoogleFonts.notoSansKr(
                  color: ink,
                  fontSize: 30,
                  height: 1.2,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '최신 AI와 체질 전문 한의사가 만든 사상체질 분석',
                style: GoogleFonts.notoSansKr(
                  color: const Color(0xFF5B6470),
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                  childAspectRatio: 1.15,
                  padding: EdgeInsets.zero,
                  children: [
                    for (final t in _tiles)
                      Container(
                        color: t.$3,
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              t.$1,
                              style: GoogleFonts.notoSansKr(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              t.$2,
                              style: GoogleFonts.notoSansKr(
                                color: Colors.white.withValues(alpha: 0.92),
                                fontSize: 12.5,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: onStart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ink,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    '무료로 체질 분석 시작',
                    style: GoogleFonts.notoSansKr(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '4가지 체질 중 당신은 어디에 속할까요?',
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSansKr(
                  color: const Color(0xFF5B6470),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
