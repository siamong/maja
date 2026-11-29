import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'health_create_component_widget.dart' show HealthCreateComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HealthCreateComponentModel
    extends FlutterFlowModel<HealthCreateComponentWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for recommendedTitle widget.
  FocusNode? recommendedTitleFocusNode;
  TextEditingController? recommendedTitleTextController;
  String? Function(BuildContext, String?)?
      recommendedTitleTextControllerValidator;
  String? _recommendedTitleTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for recommendedContent widget.
  FocusNode? recommendedContentFocusNode;
  TextEditingController? recommendedContentTextController;
  String? Function(BuildContext, String?)?
      recommendedContentTextControllerValidator;
  String? _recommendedContentTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for avoidTitle widget.
  FocusNode? avoidTitleFocusNode1;
  TextEditingController? avoidTitleTextController1;
  String? Function(BuildContext, String?)? avoidTitleTextController1Validator;
  String? _avoidTitleTextController1Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for avoidTitle widget.
  FocusNode? avoidTitleFocusNode2;
  TextEditingController? avoidTitleTextController2;
  String? Function(BuildContext, String?)? avoidTitleTextController2Validator;
  String? _avoidTitleTextController2Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for details widget.
  FocusNode? detailsFocusNode;
  TextEditingController? detailsTextController;
  String? Function(BuildContext, String?)? detailsTextControllerValidator;
  String? _detailsTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    recommendedTitleTextControllerValidator =
        _recommendedTitleTextControllerValidator;
    recommendedContentTextControllerValidator =
        _recommendedContentTextControllerValidator;
    avoidTitleTextController1Validator = _avoidTitleTextController1Validator;
    avoidTitleTextController2Validator = _avoidTitleTextController2Validator;
    detailsTextControllerValidator = _detailsTextControllerValidator;
  }

  @override
  void dispose() {
    recommendedTitleFocusNode?.dispose();
    recommendedTitleTextController?.dispose();

    recommendedContentFocusNode?.dispose();
    recommendedContentTextController?.dispose();

    avoidTitleFocusNode1?.dispose();
    avoidTitleTextController1?.dispose();

    avoidTitleFocusNode2?.dispose();
    avoidTitleTextController2?.dispose();

    detailsFocusNode?.dispose();
    detailsTextController?.dispose();
  }
}
