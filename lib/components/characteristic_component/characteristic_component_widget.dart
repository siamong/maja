import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'characteristic_component_model.dart';
export 'characteristic_component_model.dart';

class CharacteristicComponentWidget extends StatefulWidget {
  const CharacteristicComponentWidget({
    super.key,
    required this.characteristicCategoryId,
    required this.specificPersonalityId,
  });

  final int? characteristicCategoryId;
  final int? specificPersonalityId;

  @override
  State<CharacteristicComponentWidget> createState() =>
      _CharacteristicComponentWidgetState();
}

class _CharacteristicComponentWidgetState
    extends State<CharacteristicComponentWidget> {
  late CharacteristicComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CharacteristicComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.specificPersonalityResult =
          await SpecificPersonalityTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'id',
          widget!.specificPersonalityId,
        ),
      );
      _model.characteristicResult = await CharacteristicTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'specific_personality',
          widget!.specificPersonalityId,
        ),
      );
      _model.characteristicDetailsResult =
          await CharacteristicDetailsTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'characteristic',
          _model.characteristicResult?.firstOrNull?.id,
        ),
      );
      _model.specificPersonality =
          _model.specificPersonalityResult?.firstOrNull;
      _model.characteristicDetails = _model.characteristicDetailsResult!
          .toList()
          .cast<CharacteristicDetailsRow>();
      _model.characteristic =
          _model.characteristicResult!.toList().cast<CharacteristicRow>();
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<List<CharacteristicCategoryRow>>(
              future: CharacteristicCategoryTable().queryRows(
                queryFn: (q) => q.eqOrNull(
                  'id',
                  widget!.characteristicCategoryId,
                ),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 50.0,
                      height: 50.0,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<CharacteristicCategoryRow>
                    textCharacteristicCategoryRowList = snapshot.data!;

                return Text(
                  valueOrDefault<String>(
                    textCharacteristicCategoryRowList.firstOrNull?.title,
                    'Category Name',
                  ),
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        font: GoogleFonts.notoSansKr(
                          fontWeight: FontWeight.bold,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                );
              },
            ),
            FutureBuilder<List<CharacteristicRow>>(
              future: CharacteristicTable().queryRows(
                queryFn: (q) => q
                    .eqOrNull(
                      'category',
                      widget!.characteristicCategoryId,
                    )
                    .eqOrNull(
                      'specific_personality',
                      widget!.specificPersonalityId,
                    ),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 50.0,
                      height: 50.0,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<CharacteristicRow> containerCharacteristicRowList =
                    snapshot.data!;

                return Container(
                  decoration: BoxDecoration(),
                  child: Builder(
                    builder: (context) {
                      final characteristicEntry =
                          containerCharacteristicRowList.toList();

                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(characteristicEntry.length,
                            (characteristicEntryIndex) {
                          final characteristicEntryItem =
                              characteristicEntry[characteristicEntryIndex];
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    (int index) {
                                      return "${index + 1}. ";
                                    }(valueOrDefault<int>(
                                      characteristicEntryIndex,
                                      0,
                                    )),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.notoSansKr(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 16.0, 0.0, 16.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          characteristicEntryItem.title,
                                          '-',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.notoSansKr(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.8,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 16.0),
                                child: FutureBuilder<
                                    List<CharacteristicDetailsRow>>(
                                  future:
                                      CharacteristicDetailsTable().queryRows(
                                    queryFn: (q) => q
                                        .eqOrNull(
                                          'characteristic',
                                          valueOrDefault<int>(
                                            characteristicEntryItem.id,
                                            0,
                                          ),
                                        )
                                        .eqOrNull(
                                          'specific_personality',
                                          widget!.specificPersonalityId,
                                        ),
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<CharacteristicDetailsRow>
                                        columnCharacteristicDetailsRowList =
                                        snapshot.data!;

                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(
                                          columnCharacteristicDetailsRowList
                                              .length, (columnIndex) {
                                        final columnCharacteristicDetailsRow =
                                            columnCharacteristicDetailsRowList[
                                                columnIndex];
                                        return Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 8.0, 12.0, 0.0),
                                              child: Text(
                                                '●',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 6.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                valueOrDefault<String>(
                                                  columnCharacteristicDetailsRow
                                                      .detail,
                                                  'Null Detail',
                                                ),
                                                textAlign: TextAlign.justify,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.8,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                          lineHeight: 1.5,
                                                        ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }).divide(SizedBox(height: 4.0)),
                                    );
                                  },
                                ),
                              ),
                              if (containerCharacteristicRowList.length !=
                                  valueOrDefault<int>(
                                    valueOrDefault<int>(
                                          characteristicEntryIndex,
                                          0,
                                        ) +
                                        1,
                                    0,
                                  ))
                                Divider(
                                  height: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context).alternate,
                                ),
                            ],
                          );
                        }),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
