import '/backend/supabase/supabase.dart';
import '/components/side_nav_widget.dart';
import '/components/survey_edit_component/survey_edit_component_widget.dart';
import '/components/survey_table_row_component/survey_table_row_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'admin_survey_widget.dart' show AdminSurveyWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminSurveyModel extends FlutterFlowModel<AdminSurveyWidget> {
  ///  Local state fields for this page.

  List<String> headers = [
    'Title',
    'Gender',
    'Age Group',
    'A or B',
    'C or D',
    'Type',
    'Description'
  ];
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
  // State field(s) for gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for ageGroup widget.
  String? ageGroupValue;
  FormFieldController<String>? ageGroupValueController;
  // Models for SurveyTableRowComponent dynamic component.
  late FlutterFlowDynamicModels<SurveyTableRowComponentModel>
      surveyTableRowComponentModels;

  @override
  void initState(BuildContext context) {
    sideNavModel = createModel(context, () => SideNavModel());
    surveyTableRowComponentModels =
        FlutterFlowDynamicModels(() => SurveyTableRowComponentModel());
  }

  @override
  void dispose() {
    sideNavModel.dispose();
    surveyTableRowComponentModels.dispose();
  }
}
