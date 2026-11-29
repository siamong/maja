import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/backend/supabase/supabase.dart';
import '/components/constitution_dial.dart';
import '/components/store_list_tile_component/store_list_tile_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';

/// Redesign step 5: store items matched to the reader's constitution,
/// shown at the bottom of the premium report.
class ConstitutionProducts extends StatefulWidget {
  const ConstitutionProducts({
    super.key,
    required this.specificPersonalityId,
    this.generalPersonalityId,
    this.constitutionName,
    this.userGender,
    this.userBirthdate,
  });

  final int specificPersonalityId;
  final int? generalPersonalityId;
  final String? constitutionName;

  /// 'Female' / 'Male'. Defaults to the signed-in user's profile.
  final String? userGender;

  /// Defaults to the signed-in user's profile.
  final DateTime? userBirthdate;

  @override
  State<ConstitutionProducts> createState() => _ConstitutionProductsState();
}

class _ConstitutionProductsState extends State<ConstitutionProducts> {
  late final Future<List<StoreItemRow>> _items = _load();

  /// Store items use '10대'…'70대'; returns null when the age is unknown.
  static String? _decade(DateTime? birth) {
    if (birth == null || birth.year < 1900) return null;
    final now = DateTime.now();
    var age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    if (age < 0) return null;
    final d = (age ~/ 10).clamp(1, 7) * 10;
    return '$d대';
  }

  /// Store items use '남성' / '여성' / '남녀공통' (or empty for any).
  static bool _genderFits(String? itemGender, String? userGender) {
    final g = (userGender ?? '').toLowerCase();
    if (g.isEmpty || itemGender == null || itemGender.isEmpty) return true;
    if (itemGender == '여성') return g == 'female';
    if (itemGender == '남성') return g == 'male';
    return true;
  }

  Future<List<StoreItemRow>> _load() async {
    final sid = widget.specificPersonalityId;
    final gid = widget.generalPersonalityId;
    final user = FFAppState().CurrentUser;
    final gender = widget.userGender ?? user.gender;
    final decade = _decade(widget.userBirthdate ?? user.birthdate);
    final filter = gid != null
        ? 'specific_personality_ids.cs.{$sid},general_personality_ids.cs.{$gid}'
        : 'specific_personality_ids.cs.{$sid}';
    List<StoreItemRow> rows;
    try {
      rows = await StoreItemTable().queryRows(
        queryFn: (q) => q.or(filter).order('created_at', ascending: false),
        limit: 40,
      );
    } catch (_) {
      return const []; // section hides itself; the report still renders
    }
    // Drop hidden items and ones aimed at another gender or age group.
    final visible = rows
        .where((r) => r.isHidden != true)
        .where((r) => _genderFits(r.gender, gender))
        .where((r) =>
            decade == null || r.ageGroup.isEmpty || r.ageGroup.contains(decade))
        .toList();
    // Exact 8-type matches first, then items aimed at fewer constitutions
    // (more targeted), then newest (query order).
    int rank(StoreItemRow r) =>
        (r.specificPersonalityIds.contains(sid) ? 0 : 100) +
        (r.generalPersonalityIds.isEmpty ? 4 : r.generalPersonalityIds.length);
    final order = {for (var i = 0; i < visible.length; i++) visible[i]: i};
    visible.sort((a, b) {
      final c = rank(a).compareTo(rank(b));
      return c != 0 ? c : order[a]!.compareTo(order[b]!);
    });
    return visible.take(4).toList();
  }

  @override
  Widget build(BuildContext context) {
    final color = ConstitutionColors.of(widget.constitutionName);
    final name = (widget.constitutionName?.isNotEmpty ?? false)
        ? widget.constitutionName!
        : '내 체질';
    return FutureBuilder<List<StoreItemRow>>(
      future: _items,
      builder: (context, snapshot) {
        final items = snapshot.data ?? const <StoreItemRow>[];
        if (snapshot.connectionState == ConnectionState.done && items.isEmpty) {
          return const SizedBox.shrink();
        }
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 36),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.07),
            border: Border(top: BorderSide(color: color, width: 4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$name 맞춤 추천',
                style: GoogleFonts.notoSansKr(
                  color: ConstitutionColors.ink,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '보고서 내용을 바탕으로 체질에 맞춰 고른 상품이에요',
                style: GoogleFonts.notoSansKr(
                  color: const Color(0xFF5B6470),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              if (snapshot.connectionState != ConnectionState.done)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                )
              else
                ...[
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Center(
                        child: StoreListTileComponentWidget(
                        key: ValueKey('constitution_product_${item.id}'),
                        storeItem: item,
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  OutlinedButton(
                    onPressed: () => context.pushNamed(StoreWidget.routeName),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      side: const BorderSide(color: ConstitutionColors.ink),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      '스토어에서 더 보기',
                      style: GoogleFonts.notoSansKr(
                        color: ConstitutionColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
            ],
          ),
        );
      },
    );
  }
}
