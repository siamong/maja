import '/admin/components/characteristic_add_widget/characteristic_add_widget_widget.dart';
import '/admin/components/characteristic_details_admin_component/characteristic_details_admin_component_widget.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'characteristic_admin_component_widget.dart'
    show CharacteristicAdminComponentWidget;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CharacteristicAdminComponentModel
    extends FlutterFlowModel<CharacteristicAdminComponentWidget> {
  ///  State fields for stateful widgets in this component.

  Completer<List<CharacteristicRow>>? requestCompleter;
  // Model for CharacteristicAddWidget component.
  late CharacteristicAddWidgetModel characteristicAddWidgetModel;

  @override
  void initState(BuildContext context) {
    characteristicAddWidgetModel =
        createModel(context, () => CharacteristicAddWidgetModel());
  }

  @override
  void dispose() {
    characteristicAddWidgetModel.dispose();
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
