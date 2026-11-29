import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'survey_loading_results_widget.dart' show SurveyLoadingResultsWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class SurveyLoadingResultsModel
    extends FlutterFlowModel<SurveyLoadingResultsWidget> {
  ///  Local state fields for this page.

  List<ChoicesRow> selectedChoices = [];
  void addToSelectedChoices(ChoicesRow item) => selectedChoices.add(item);
  void removeFromSelectedChoices(ChoicesRow item) =>
      selectedChoices.remove(item);
  void removeAtIndexFromSelectedChoices(int index) =>
      selectedChoices.removeAt(index);
  void insertAtIndexInSelectedChoices(int index, ChoicesRow item) =>
      selectedChoices.insert(index, item);
  void updateSelectedChoicesAtIndex(int index, Function(ChoicesRow) updateFn) =>
      selectedChoices[index] = updateFn(selectedChoices[index]);

  ChoicesRow? selectedChoice;

  int points = 0;

  String? selected;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Insert Row] action in surveyLoadingResults widget.
  ResponsesRow? resultingValue;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
  }
}
