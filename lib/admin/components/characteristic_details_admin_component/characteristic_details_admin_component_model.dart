import '/admin/components/characteristic_detail_add_form/characteristic_detail_add_form_widget.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'characteristic_details_admin_component_widget.dart'
    show CharacteristicDetailsAdminComponentWidget;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CharacteristicDetailsAdminComponentModel
    extends FlutterFlowModel<CharacteristicDetailsAdminComponentWidget> {
  ///  Local state fields for this component.

  bool isEditTitle = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for CharacteristicTextField widget.
  FocusNode? characteristicTextFieldFocusNode;
  TextEditingController? characteristicTextFieldTextController;
  String? Function(BuildContext, String?)?
      characteristicTextFieldTextControllerValidator;
  Completer<List<CharacteristicDetailsRow>>? requestCompleter;
  // Model for CharacteristicDetailAddForm component.
  late CharacteristicDetailAddFormModel characteristicDetailAddFormModel;

  @override
  void initState(BuildContext context) {
    characteristicDetailAddFormModel =
        createModel(context, () => CharacteristicDetailAddFormModel());
  }

  @override
  void dispose() {
    characteristicTextFieldFocusNode?.dispose();
    characteristicTextFieldTextController?.dispose();

    characteristicDetailAddFormModel.dispose();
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
