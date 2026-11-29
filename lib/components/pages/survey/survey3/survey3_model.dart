import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'survey3_widget.dart' show Survey3Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class Survey3Model extends FlutterFlowModel<Survey3Widget> {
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

  String? selected;

  List<String> pointGoesTo = [];
  void addToPointGoesTo(String item) => pointGoesTo.add(item);
  void removeFromPointGoesTo(String item) => pointGoesTo.remove(item);
  void removeAtIndexFromPointGoesTo(int index) => pointGoesTo.removeAt(index);
  void insertAtIndexInPointGoesTo(int index, String item) =>
      pointGoesTo.insert(index, item);
  void updatePointGoesToAtIndex(int index, Function(String) updateFn) =>
      pointGoesTo[index] = updateFn(pointGoesTo[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in survey3 widget.
  List<SurveysRow>? surveyResult2;
  // Stores action output result for [Backend Call - Query Rows] action in survey3 widget.
  List<QuestionsRow>? questionsResult2;
  // Stores action output result for [Backend Call - Query Rows] action in survey3 widget.
  List<SurveysRow>? surveyResult;
  // Stores action output result for [Backend Call - Query Rows] action in survey3 widget.
  List<QuestionsRow>? questionsResult;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Stores action output result for [Backend Call - API (SendKakaoNotification)] action in Container widget.
  ApiCallResponse? apiResult9bv;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
  }
}
