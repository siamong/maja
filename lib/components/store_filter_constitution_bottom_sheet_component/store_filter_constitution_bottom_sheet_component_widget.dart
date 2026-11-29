import '/backend/supabase/supabase.dart';
import '/components/store_filter_tile_component/store_filter_tile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'store_filter_constitution_bottom_sheet_component_model.dart';
export 'store_filter_constitution_bottom_sheet_component_model.dart';

class StoreFilterConstitutionBottomSheetComponentWidget extends StatefulWidget {
  const StoreFilterConstitutionBottomSheetComponentWidget({
    super.key,
    this.initialSelelected,
  });

  final List<String>? initialSelelected;

  @override
  State<StoreFilterConstitutionBottomSheetComponentWidget> createState() =>
      _StoreFilterConstitutionBottomSheetComponentWidgetState();
}

class _StoreFilterConstitutionBottomSheetComponentWidgetState
    extends State<StoreFilterConstitutionBottomSheetComponentWidget> {
  late StoreFilterConstitutionBottomSheetComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(
        context, () => StoreFilterConstitutionBottomSheetComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget!.initialSelelected != null &&
          (widget!.initialSelelected)!.isNotEmpty) {
        _model.constitutionsSelected =
            widget!.initialSelelected!.toList().cast<String>();
        safeSetState(() {});
      }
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
      constraints: BoxConstraints(
        maxHeight: 500.0,
      ),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 0.0, 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                FlutterFlowIconButton(
                  borderRadius: 8.0,
                  buttonSize: 40.0,
                  fillColor: Colors.transparent,
                  icon: Icon(
                    Icons.arrow_back,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: Text(
                    '체질',
                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight:
                              FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional(1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          _model.constitutionsSelected = [];
                          safeSetState(() {});
                        },
                        text: '초기화',
                        options: FFButtonOptions(
                          height: 40.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Colors.transparent,
                          textStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.notoSansKr(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          FutureBuilder<List<SpecificPersonalityRow>>(
            future: SpecificPersonalityTable().queryRows(
              queryFn: (q) => q,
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
              List<SpecificPersonalityRow> columnSpecificPersonalityRowList =
                  snapshot.data!;

              return Column(
                mainAxisSize: MainAxisSize.max,
                children: List.generate(columnSpecificPersonalityRowList.length,
                    (columnIndex) {
                  final columnSpecificPersonalityRow =
                      columnSpecificPersonalityRowList[columnIndex];
                  return StoreFilterTileComponentWidget(
                    key: Key(
                        'Keya6w_${columnIndex}_of_${columnSpecificPersonalityRowList.length}'),
                    text: valueOrDefault<String>(
                      columnSpecificPersonalityRow.name,
                      'No Personality Name',
                    ),
                    isSelected: _model.constitutionsSelected
                        .contains(columnSpecificPersonalityRow.id.toString()),
                    onSelect: () async {
                      _model.addToConstitutionsSelected(
                          columnSpecificPersonalityRow.id.toString());
                      safeSetState(() {});
                    },
                    onUnselect: () async {
                      _model.removeFromConstitutionsSelected(
                          columnSpecificPersonalityRow.id.toString());
                      safeSetState(() {});
                    },
                  );
                }),
              );
            },
          ),
          FFButtonWidget(
            onPressed: () async {
              Navigator.pop(context, _model.constitutionsSelected);
            },
            text: '확인',
            options: FFButtonOptions(
              width: double.infinity,
              height: 48.0,
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              color: FlutterFlowTheme.of(context).primary,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.notoSansKr(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: Colors.white,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
              elevation: 0.0,
              borderRadius: BorderRadius.circular(0.0),
            ),
          ),
        ],
      ),
    );
  }
}
