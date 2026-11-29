import '/admin/components/personality_edit_component/personality_edit_component_widget.dart';
import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/personality_table_row_component/personality_table_row_component_widget.dart';
import '/components/side_nav_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'admin_personalities_widget.dart' show AdminPersonalitiesWidget;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminPersonalitiesModel
    extends FlutterFlowModel<AdminPersonalitiesWidget> {
  ///  Local state fields for this page.

  List<String> headers = ['8체질', '사상체질', '주요특징', '기타'];
  void addToHeaders(String item) => headers.add(item);
  void removeFromHeaders(String item) => headers.remove(item);
  void removeAtIndexFromHeaders(int index) => headers.removeAt(index);
  void insertAtIndexInHeaders(int index, String item) =>
      headers.insert(index, item);
  void updateHeadersAtIndex(int index, Function(String) updateFn) =>
      headers[index] = updateFn(headers[index]);

  ///  State fields for stateful widgets in this page.

  // Model for sideNav component.
  late SideNavModel sideNavModel;
  Completer<List<SpecificPersonalityRow>>? requestCompleter;

  @override
  void initState(BuildContext context) {
    sideNavModel = createModel(context, () => SideNavModel());
  }

  @override
  void dispose() {
    sideNavModel.dispose();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
