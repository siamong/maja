import '/admin/components/characteristic_add_widget/characteristic_add_widget_widget.dart';
import '/admin/components/characteristic_details_admin_component/characteristic_details_admin_component_widget.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'characteristic_admin_component_model.dart';
export 'characteristic_admin_component_model.dart';

class CharacteristicAdminComponentWidget extends StatefulWidget {
  const CharacteristicAdminComponentWidget({
    super.key,
    this.characteristicCategory,
    int? specificPersonalityId,
  }) : this.specificPersonalityId = specificPersonalityId ?? 0;

  final CharacteristicCategoryRow? characteristicCategory;
  final int specificPersonalityId;

  @override
  State<CharacteristicAdminComponentWidget> createState() =>
      _CharacteristicAdminComponentWidgetState();
}

class _CharacteristicAdminComponentWidgetState
    extends State<CharacteristicAdminComponentWidget> {
  late CharacteristicAdminComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CharacteristicAdminComponentModel());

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
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            valueOrDefault<String>(
              widget!.characteristicCategory?.categoryName,
              'No category_name',
            ),
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  font: GoogleFonts.notoSansKr(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                ),
          ),
          FutureBuilder<List<CharacteristicRow>>(
            future: (_model.requestCompleter ??=
                    Completer<List<CharacteristicRow>>()
                      ..complete(CharacteristicTable().queryRows(
                        queryFn: (q) => q
                            .eqOrNull(
                              'specific_personality',
                              widget!.specificPersonalityId,
                            )
                            .eqOrNull(
                              'category',
                              valueOrDefault<int>(
                                widget!.characteristicCategory?.id,
                                0,
                              ),
                            )
                            .order('id', ascending: true),
                      )))
                .future,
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
              List<CharacteristicRow>
                  characteristicColumnCharacteristicRowList = snapshot.data!;

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                    characteristicColumnCharacteristicRowList.length,
                    (characteristicColumnIndex) {
                  final characteristicColumnCharacteristicRow =
                      characteristicColumnCharacteristicRowList[
                          characteristicColumnIndex];
                  return Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                    child: CharacteristicDetailsAdminComponentWidget(
                      key: Key(
                          'Key86n_${characteristicColumnIndex}_of_${characteristicColumnCharacteristicRowList.length}'),
                      characteristic: characteristicColumnCharacteristicRow,
                      onUpdateCharacteristic: () async {
                        safeSetState(() => _model.requestCompleter = null);
                        await _model.waitForRequestCompleted();

                        safeSetState(() {});
                      },
                    ),
                  );
                }).divide(SizedBox(height: 16.0)),
              );
            },
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
            child: wrapWithModel(
              model: _model.characteristicAddWidgetModel,
              updateCallback: () => safeSetState(() {}),
              child: CharacteristicAddWidgetWidget(
                specificPersonalityId: widget!.specificPersonalityId,
                characteristicCategory: widget!.characteristicCategory!,
                onAdd: () async {
                  safeSetState(() => _model.requestCompleter = null);
                  await _model.waitForRequestCompleted();
                },
              ),
            ),
          ),
        ].divide(SizedBox(height: 24.0)),
      ),
    );
  }
}
