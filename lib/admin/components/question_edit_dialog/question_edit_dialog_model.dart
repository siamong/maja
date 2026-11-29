import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'question_edit_dialog_widget.dart' show QuestionEditDialogWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class QuestionEditDialogModel
    extends FlutterFlowModel<QuestionEditDialogWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for question widget.
  FocusNode? questionFocusNode;
  TextEditingController? questionTextController;
  String? Function(BuildContext, String?)? questionTextControllerValidator;
  String? _questionTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for QuestionType widget.
  String? questionTypeValue;
  FormFieldController<String>? questionTypeValueController;
  // State field(s) for questionA widget.
  FocusNode? questionAFocusNode;
  TextEditingController? questionATextController;
  String? Function(BuildContext, String?)? questionATextControllerValidator;
  // State field(s) for questionB widget.
  FocusNode? questionBFocusNode;
  TextEditingController? questionBTextController;
  String? Function(BuildContext, String?)? questionBTextControllerValidator;
  // State field(s) for order widget.
  FocusNode? orderFocusNode;
  TextEditingController? orderTextController;
  String? Function(BuildContext, String?)? orderTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChoicesRow>? choiceAResult;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ChoicesRow>? choiceBResult;

  @override
  void initState(BuildContext context) {
    questionTextControllerValidator = _questionTextControllerValidator;
  }

  @override
  void dispose() {
    questionFocusNode?.dispose();
    questionTextController?.dispose();

    questionAFocusNode?.dispose();
    questionATextController?.dispose();

    questionBFocusNode?.dispose();
    questionBTextController?.dispose();

    orderFocusNode?.dispose();
    orderTextController?.dispose();
  }
}
