import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'premium_characteristic_component_model.dart';
export 'premium_characteristic_component_model.dart';

class PremiumCharacteristicComponentWidget extends StatefulWidget {
  const PremiumCharacteristicComponentWidget({
    super.key,
    required this.healthCharacteristicCategoryId,
    required this.specificPersonalityId,
  });

  final int? healthCharacteristicCategoryId;
  final int? specificPersonalityId;

  @override
  State<PremiumCharacteristicComponentWidget> createState() =>
      _PremiumCharacteristicComponentWidgetState();
}

class _PremiumCharacteristicComponentWidgetState
    extends State<PremiumCharacteristicComponentWidget> {
  late PremiumCharacteristicComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PremiumCharacteristicComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<HealthCharacteristicRow>>(
      future: HealthCharacteristicTable().querySingleRow(
        queryFn: (q) => q
            .eqOrNull(
              'specific_personality',
              widget!.specificPersonalityId,
            )
            .eqOrNull(
              'category',
              widget!.healthCharacteristicCategoryId,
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
        List<HealthCharacteristicRow> containerHealthCharacteristicRowList =
            snapshot.data!;

        final containerHealthCharacteristicRow =
            containerHealthCharacteristicRowList.isNotEmpty
                ? containerHealthCharacteristicRowList.first
                : null;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(
              color: Color(0xFFE8E9EB),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FutureBuilder<List<HealthCharacteristicCategoryRow>>(
                  future: HealthCharacteristicCategoryTable().querySingleRow(
                    queryFn: (q) => q.eqOrNull(
                      'id',
                      widget!.healthCharacteristicCategoryId,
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
                    List<HealthCharacteristicCategoryRow>
                        containerHealthCharacteristicCategoryRowList =
                        snapshot.data!;

                    final containerHealthCharacteristicCategoryRow =
                        containerHealthCharacteristicCategoryRowList.isNotEmpty
                            ? containerHealthCharacteristicCategoryRowList.first
                            : null;

                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(),
                      child: Builder(
                        builder: (context) {
                          if ((String source) {
                            return source.contains("{specificPersonality}");
                          }(containerHealthCharacteristicCategoryRow!.title!)) {
                            return FutureBuilder<List<SpecificPersonalityRow>>(
                              future: SpecificPersonalityTable().querySingleRow(
                                queryFn: (q) => q.eqOrNull(
                                  'id',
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
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<SpecificPersonalityRow>
                                    containerSpecificPersonalityRowList =
                                    snapshot.data!;

                                final containerSpecificPersonalityRow =
                                    containerSpecificPersonalityRowList
                                            .isNotEmpty
                                        ? containerSpecificPersonalityRowList
                                            .first
                                        : null;

                                return Container(
                                  decoration: BoxDecoration(),
                                  child: Text(
                                    valueOrDefault<String>(
                                      (String title,
                                              String specificPersonality) {
                                        return title.replaceAll(
                                            "{specificPersonality}",
                                            specificPersonality);
                                      }(
                                          valueOrDefault<String>(
                                            containerHealthCharacteristicCategoryRow
                                                ?.title,
                                            'Missing Title',
                                          ),
                                          containerSpecificPersonalityRow!
                                              .name!),
                                      'Missing Personality Title',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.notoSansKr(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                );
                              },
                            );
                          } else {
                            return Text(
                              valueOrDefault<String>(
                                containerHealthCharacteristicCategoryRow?.title,
                                'Missing Title',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.notoSansKr(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
                if (valueOrDefault<bool>(
                  containerHealthCharacteristicRow?.details != null &&
                      containerHealthCharacteristicRow?.details != '',
                  false,
                ))
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        containerHealthCharacteristicRow?.details,
                        'Missing Details',
                      ),
                      textAlign: TextAlign.start,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.notoSansKr(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                            lineHeight: 1.5,
                          ),
                    ),
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      containerHealthCharacteristicRow?.recomendedTitle,
                      '[Recommended]',
                    ),
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 24.0),
                  child: Text(
                    functions.koreanWordBreak(valueOrDefault<String>(
                      containerHealthCharacteristicRow?.recommendedContent,
                      'Missing Recommended Content',
                    )),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
                Divider(
                  height: 1.0,
                  thickness: 1.0,
                  color: FlutterFlowTheme.of(context).alternate,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      containerHealthCharacteristicRow?.avoidTitle,
                      '[Avoid Title]',
                    ),
                    style: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                  child: Text(
                    functions.koreanWordBreak(valueOrDefault<String>(
                      containerHealthCharacteristicRow?.avoidContent,
                      'Missing Avoid Content',
                    )),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
