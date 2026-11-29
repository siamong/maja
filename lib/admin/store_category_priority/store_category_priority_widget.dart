import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'store_category_priority_model.dart';
export 'store_category_priority_model.dart';

class StoreCategoryPriorityWidget extends StatefulWidget {
  const StoreCategoryPriorityWidget({
    super.key,
    required this.storeCategoryPriority,
    required this.refreshDb,
  });

  final StoreCategoryPriorityRow? storeCategoryPriority;
  final Future Function()? refreshDb;

  @override
  State<StoreCategoryPriorityWidget> createState() =>
      _StoreCategoryPriorityWidgetState();
}

class _StoreCategoryPriorityWidgetState
    extends State<StoreCategoryPriorityWidget> {
  late StoreCategoryPriorityModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StoreCategoryPriorityModel());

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
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              valueOrDefault<String>(
                widget!.storeCategoryPriority?.category,
                'categoryName',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.notoSansKr(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            FlutterFlowDropDown<String>(
              controller: _model.dropDownCategoryPriorityValueController ??=
                  FormFieldController<String>(
                _model.dropDownCategoryPriorityValue ??=
                    widget!.storeCategoryPriority?.priority?.toString(),
              ),
              options: ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10'],
              onChanged: (val) async {
                safeSetState(() => _model.dropDownCategoryPriorityValue = val);
                await StoreCategoryPriorityTable().update(
                  data: {
                    'priority':
                        int.parse((_model.dropDownCategoryPriorityValue!)),
                  },
                  matchingRows: (rows) => rows.eqOrNull(
                    'category',
                    widget!.storeCategoryPriority?.category,
                  ),
                );
                await widget.refreshDb?.call();
              },
              width: 100.0,
              height: 40.0,
              textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.notoSansKr(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              hintText: '순서',
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 24.0,
              ),
              fillColor: FlutterFlowTheme.of(context).primaryBackground,
              elevation: 2.0,
              borderColor: Colors.transparent,
              borderWidth: 0.0,
              borderRadius: 8.0,
              margin: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              hidesUnderline: true,
              isOverButton: false,
              isSearchable: false,
              isMultiSelect: false,
            ),
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                var confirmDialogResponse = await showDialog<bool>(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('카테고리 삭제'),
                          content: Text('카테고리를 삭제하시겠습니까?'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, false),
                              child: Text('취소'),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, true),
                              child: Text('확인'),
                            ),
                          ],
                        );
                      },
                    ) ??
                    false;
                if (confirmDialogResponse) {
                  await StoreCategoryPriorityTable().delete(
                    matchingRows: (rows) => rows.eqOrNull(
                      'category',
                      widget!.storeCategoryPriority?.category,
                    ),
                  );
                  await widget.refreshDb?.call();
                }
              },
              child: Icon(
                Icons.restore_from_trash,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 30.0,
              ),
            ),
          ].divide(SizedBox(width: 5.0)),
        ),
      ),
    );
  }
}
