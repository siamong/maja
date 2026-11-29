import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'work_out_detail_component_widget.dart'
    show WorkOutDetailComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class WorkOutDetailComponentModel
    extends FlutterFlowModel<WorkOutDetailComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for WorkOutEffectField widget.
  FocusNode? workOutEffectFieldFocusNode;
  TextEditingController? workOutEffectFieldTextController;
  String? Function(BuildContext, String?)?
      workOutEffectFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    workOutEffectFieldFocusNode?.dispose();
    workOutEffectFieldTextController?.dispose();
  }
}
