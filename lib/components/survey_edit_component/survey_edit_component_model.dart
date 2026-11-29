import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'survey_edit_component_widget.dart' show SurveyEditComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SurveyEditComponentModel
    extends FlutterFlowModel<SurveyEditComponentWidget> {
  ///  Local state fields for this component.

  List<String> genderValues = ['male', 'female'];
  void addToGenderValues(String item) => genderValues.add(item);
  void removeFromGenderValues(String item) => genderValues.remove(item);
  void removeAtIndexFromGenderValues(int index) => genderValues.removeAt(index);
  void insertAtIndexInGenderValues(int index, String item) =>
      genderValues.insert(index, item);
  void updateGenderValuesAtIndex(int index, Function(String) updateFn) =>
      genderValues[index] = updateFn(genderValues[index]);

  List<String> genderLabel = ['Male', 'Female'];
  void addToGenderLabel(String item) => genderLabel.add(item);
  void removeFromGenderLabel(String item) => genderLabel.remove(item);
  void removeAtIndexFromGenderLabel(int index) => genderLabel.removeAt(index);
  void insertAtIndexInGenderLabel(int index, String item) =>
      genderLabel.insert(index, item);
  void updateGenderLabelAtIndex(int index, Function(String) updateFn) =>
      genderLabel[index] = updateFn(genderLabel[index]);

  List<String> ageGroupValues = ['<11', '11-17', '18-38', '39-64', '>64'];
  void addToAgeGroupValues(String item) => ageGroupValues.add(item);
  void removeFromAgeGroupValues(String item) => ageGroupValues.remove(item);
  void removeAtIndexFromAgeGroupValues(int index) =>
      ageGroupValues.removeAt(index);
  void insertAtIndexInAgeGroupValues(int index, String item) =>
      ageGroupValues.insert(index, item);
  void updateAgeGroupValuesAtIndex(int index, Function(String) updateFn) =>
      ageGroupValues[index] = updateFn(ageGroupValues[index]);

  List<String> ageGroupLabel = [
    'Less than 11 (<11)',
    '12 to 17',
    '18 to 38',
    '39 - 64',
    'More than 64 (>64)'
  ];
  void addToAgeGroupLabel(String item) => ageGroupLabel.add(item);
  void removeFromAgeGroupLabel(String item) => ageGroupLabel.remove(item);
  void removeAtIndexFromAgeGroupLabel(int index) =>
      ageGroupLabel.removeAt(index);
  void insertAtIndexInAgeGroupLabel(int index, String item) =>
      ageGroupLabel.insert(index, item);
  void updateAgeGroupLabelAtIndex(int index, Function(String) updateFn) =>
      ageGroupLabel[index] = updateFn(ageGroupLabel[index]);

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for title widget.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;
  String? _titleTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for ageGroup widget.
  String? ageGroupValue;
  FormFieldController<String>? ageGroupValueController;
  // State field(s) for type widget.
  String? typeValue;
  FormFieldController<String>? typeValueController;
  // State field(s) for aOrB widget.
  String? aOrBValue;
  FormFieldController<String>? aOrBValueController;
  // State field(s) for cOrD widget.
  String? cOrDValue;
  FormFieldController<String>? cOrDValueController;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;

  @override
  void initState(BuildContext context) {
    titleTextControllerValidator = _titleTextControllerValidator;
  }

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
