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
  });

  final int specificPersonalityId;
  final int? generalPersonalityId;
  final String? constitutionName;

  @override
  State<ConstitutionProducts> createState() => _ConstitutionProductsState();
}

class _ConstitutionProductsState extends State<ConstitutionProducts> {
  late final Future<List<StoreItemRow>> _items = _load();

  Future<List<StoreItemRow>> _load() async {
    final sid = widget.specificPersonalityId;
    final gid = widget.generalPersonalityId;
    final filter = gid != null
        ? 'specific_personality_ids.cs.{$sid},general_personality_ids.cs.{$gid}'
        : 'specific_personality_ids.cs.{$sid}';
    final rows = await StoreItemTable().queryRows(
      queryFn: (q) => q.or(filter).order('created_at', ascending: false),
      limit: 12,
    );
    // Exact 8-type matches first, then general (4-type) matches; hide hidden.
    final visible = rows.where((r) => r.isHidden != true).toList()
      ..sort((a, b) {
        final am = a.specificPersonalityIds.contains(sid) ? 0 : 1;
        final bm = b.specificPersonalityIds.contains(sid) ? 0 : 1;
        return am.compareTo(bm);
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
            color: color.withOpacity(0.07),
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
                      child: StoreListTileComponentWidget(
                        key: ValueKey('constitution_product_${item.id}'),
                        storeItem: item,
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
