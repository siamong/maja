import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'characteristic_detail_add_form_widget.dart'
    show CharacteristicDetailAddFormWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CharacteristicDetailAddFormModel
    extends FlutterFlowModel<CharacteristicDetailAddFormWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for characteristicDetails widget.
  FocusNode? characteristicDetailsFocusNode;
  TextEditingController? characteristicDetailsTextController;
  String? Function(BuildContext, String?)?
      characteristicDetailsTextControllerValidator;
  String? _characteristicDetailsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    characteristicDetailsTextControllerValidator =
        _characteristicDetailsTextControllerValidator;
  }

  @override
  void dispose() {
    characteristicDetailsFocusNode?.dispose();
    characteristicDetailsTextController?.dispose();
  }
}
