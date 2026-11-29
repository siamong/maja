import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'genral_personality_bar_model.dart';
export 'genral_personality_bar_model.dart';

class GenralPersonalityBarWidget extends StatefulWidget {
  const GenralPersonalityBarWidget({
    super.key,
    required this.specificPersonality,
    required this.aPoints,
    required this.bPoints,
    required this.cPoints,
    required this.dPoints,
    required this.ePoints,
    required this.fPoints,
  });

  final SpecificPersonalityRow? specificPersonality;
  final int? aPoints;
  final int? bPoints;
  final int? cPoints;
  final int? dPoints;
  final int? ePoints;
  final int? fPoints;

  @override
  State<GenralPersonalityBarWidget> createState() =>
      _GenralPersonalityBarWidgetState();
}

class _GenralPersonalityBarWidgetState
    extends State<GenralPersonalityBarWidget> {
  late GenralPersonalityBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GenralPersonalityBarModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.result = await actions.computeGeneralPersonality(
        valueOrDefault<int>(
          widget!.specificPersonality?.generalPersonality,
          0,
        ),
        widget!.aPoints!,
        widget!.bPoints!,
        valueOrDefault<int>(
          widget!.cPoints,
          0,
        ),
        widget!.dPoints!,
        widget!.ePoints!,
        widget!.fPoints!,
      );
      _model.percentage = _model.result!;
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
    return FutureBuilder<List<GeneralPersonalityRow>>(
      future: GeneralPersonalityTable().querySingleRow(
        queryFn: (q) => q.eqOrNull(
          'id',
          valueOrDefault<int>(
            widget!.specificPersonality?.generalPersonality,
            0,
          ),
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
        List<GeneralPersonalityRow> containerGeneralPersonalityRowList =
            snapshot.data!;

        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final containerGeneralPersonalityRow =
            containerGeneralPersonalityRowList.isNotEmpty
                ? containerGeneralPersonalityRowList.first
                : null;

        return Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 28.0, 0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            containerGeneralPersonalityRow?.name,
                            '-',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.notoSansKr(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '확률 ',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.notoSansKr(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                formatNumber(
                                  _model.percentage,
                                  formatType: FormatType.percent,
                                ),
                                '0.00%',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.notoSansKr(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                  child: LinearPercentIndicator(
                    percent: _model.percentage,
                    lineHeight: 8.0,
                    animation: true,
                    animateFromLastPercent: true,
                    progressColor: Color(0xFFFFA500),
                    backgroundColor: Color(0xFFF2F3F5),
                    barRadius: Radius.circular(12.0),
                    padding: EdgeInsets.zero,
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
