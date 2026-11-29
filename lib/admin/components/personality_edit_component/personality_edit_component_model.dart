import '/admin/characteristic_admin_component/characteristic_admin_component_widget.dart';
import '/admin/components/health_characteristic_admin_component/health_characteristic_admin_component_widget.dart';
import '/admin/components/work_out_detail_component/work_out_detail_component_widget.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'dart:async';
import 'personality_edit_component_widget.dart'
    show PersonalityEditComponentWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PersonalityEditComponentModel
    extends FlutterFlowModel<PersonalityEditComponentWidget> {
  ///  Local state fields for this component.

  bool isWorkoutTitleEdit = false;

  ///  State fields for stateful widgets in this component.

  final formKey3 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey5 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for specificEOrF widget.
  String? specificEOrFValue;
  FormFieldController<String>? specificEOrFValueController;
  // State field(s) for specificKeyFeatures widget.
  FocusNode? specificKeyFeaturesFocusNode;
  TextEditingController? specificKeyFeaturesTextController;
  String? Function(BuildContext, String?)?
      specificKeyFeaturesTextControllerValidator;
  String? _specificKeyFeaturesTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for specificDescription widget.
  FocusNode? specificDescriptionFocusNode;
  TextEditingController? specificDescriptionTextController;
  String? Function(BuildContext, String?)?
      specificDescriptionTextControllerValidator;
  String? _specificDescriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for specificNotes widget.
  FocusNode? specificNotesFocusNode;
  TextEditingController? specificNotesTextController;
  String? Function(BuildContext, String?)? specificNotesTextControllerValidator;
  // State field(s) for PremiumKeyFeaturesSummary widget.
  FocusNode? premiumKeyFeaturesSummaryFocusNode;
  TextEditingController? premiumKeyFeaturesSummaryTextController;
  String? Function(BuildContext, String?)?
      premiumKeyFeaturesSummaryTextControllerValidator;
  // State field(s) for HealthIssues widget.
  FocusNode? healthIssuesFocusNode;
  TextEditingController? healthIssuesTextController;
  String? Function(BuildContext, String?)? healthIssuesTextControllerValidator;
  // State field(s) for premiumKeyTitle widget.
  FocusNode? premiumKeyTitleFocusNode;
  TextEditingController? premiumKeyTitleTextController;
  String? Function(BuildContext, String?)?
      premiumKeyTitleTextControllerValidator;
  String? _premiumKeyTitleTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for premiumKeyDetails widget.
  FocusNode? premiumKeyDetailsFocusNode;
  TextEditingController? premiumKeyDetailsTextController;
  String? Function(BuildContext, String?)?
      premiumKeyDetailsTextControllerValidator;
  // State field(s) for mealDay widget.
  FormFieldController<List<String>>? mealDayValueController;
  String? get mealDayValue => mealDayValueController?.value?.firstOrNull;
  set mealDayValue(String? val) =>
      mealDayValueController?.value = val != null ? [val] : [];
  // State field(s) for period widget.
  FormFieldController<List<String>>? periodValueController;
  String? get periodValue => periodValueController?.value?.firstOrNull;
  set periodValue(String? val) =>
      periodValueController?.value = val != null ? [val] : [];
  // State field(s) for weeklyPlanMeal widget.
  FocusNode? weeklyPlanMealFocusNode;
  TextEditingController? weeklyPlanMealTextController;
  String? Function(BuildContext, String?)?
      weeklyPlanMealTextControllerValidator;
  // State field(s) for MealCautionDetails widget.
  FocusNode? mealCautionDetailsFocusNode;
  TextEditingController? mealCautionDetailsTextController;
  String? Function(BuildContext, String?)?
      mealCautionDetailsTextControllerValidator;
  String? _mealCautionDetailsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  Completer<List<MealCautionRow>>? requestCompleter2;
  // State field(s) for workoutDay widget.
  FormFieldController<List<String>>? workoutDayValueController;
  String? get workoutDayValue => workoutDayValueController?.value?.firstOrNull;
  set workoutDayValue(String? val) =>
      workoutDayValueController?.value = val != null ? [val] : [];
  Completer<List<WeeklyWorkoutPlanRow>>? requestCompleter3;
  // State field(s) for WorkOutTitleField widget.
  FocusNode? workOutTitleFieldFocusNode;
  TextEditingController? workOutTitleFieldTextController;
  String? Function(BuildContext, String?)?
      workOutTitleFieldTextControllerValidator;
  // State field(s) for WorkOutDescriptionField widget.
  FocusNode? workOutDescriptionFieldFocusNode;
  TextEditingController? workOutDescriptionFieldTextController;
  String? Function(BuildContext, String?)?
      workOutDescriptionFieldTextControllerValidator;
  // State field(s) for Duration widget.
  FocusNode? durationFocusNode;
  TextEditingController? durationTextController;
  String? Function(BuildContext, String?)? durationTextControllerValidator;
  // State field(s) for Workout widget.
  FocusNode? workoutFocusNode;
  TextEditingController? workoutTextController;
  String? Function(BuildContext, String?)? workoutTextControllerValidator;
  // State field(s) for DropDown_Intensity widget.
  String? dropDownIntensityValue;
  FormFieldController<String>? dropDownIntensityValueController;
  // State field(s) for WorkoutCautionDetails widget.
  FocusNode? workoutCautionDetailsFocusNode;
  TextEditingController? workoutCautionDetailsTextController;
  String? Function(BuildContext, String?)?
      workoutCautionDetailsTextControllerValidator;
  String? _workoutCautionDetailsTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  Completer<List<WorkoutCautionRow>>? requestCompleter1;
  Stream<List<GeneralPersonalityRow>>? containerSupabaseStream;
  // State field(s) for GeneralDescriptionSummary widget.
  FocusNode? generalDescriptionSummaryFocusNode;
  TextEditingController? generalDescriptionSummaryTextController;
  String? Function(BuildContext, String?)?
      generalDescriptionSummaryTextControllerValidator;
  // State field(s) for GeneralKeyFeaturesSummary widget.
  FocusNode? generalKeyFeaturesSummaryFocusNode;
  TextEditingController? generalKeyFeaturesSummaryTextController;
  String? Function(BuildContext, String?)?
      generalKeyFeaturesSummaryTextControllerValidator;
  // State field(s) for GeneralNotesSummary widget.
  FocusNode? generalNotesSummaryFocusNode;
  TextEditingController? generalNotesSummaryTextController;
  String? Function(BuildContext, String?)?
      generalNotesSummaryTextControllerValidator;

  @override
  void initState(BuildContext context) {
    specificKeyFeaturesTextControllerValidator =
        _specificKeyFeaturesTextControllerValidator;
    specificDescriptionTextControllerValidator =
        _specificDescriptionTextControllerValidator;
    premiumKeyTitleTextControllerValidator =
        _premiumKeyTitleTextControllerValidator;
    mealCautionDetailsTextControllerValidator =
        _mealCautionDetailsTextControllerValidator;
    workoutCautionDetailsTextControllerValidator =
        _workoutCautionDetailsTextControllerValidator;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    specificKeyFeaturesFocusNode?.dispose();
    specificKeyFeaturesTextController?.dispose();

    specificDescriptionFocusNode?.dispose();
    specificDescriptionTextController?.dispose();

    specificNotesFocusNode?.dispose();
    specificNotesTextController?.dispose();

    premiumKeyFeaturesSummaryFocusNode?.dispose();
    premiumKeyFeaturesSummaryTextController?.dispose();

    healthIssuesFocusNode?.dispose();
    healthIssuesTextController?.dispose();

    premiumKeyTitleFocusNode?.dispose();
    premiumKeyTitleTextController?.dispose();

    premiumKeyDetailsFocusNode?.dispose();
    premiumKeyDetailsTextController?.dispose();

    weeklyPlanMealFocusNode?.dispose();
    weeklyPlanMealTextController?.dispose();

    mealCautionDetailsFocusNode?.dispose();
    mealCautionDetailsTextController?.dispose();

    workOutTitleFieldFocusNode?.dispose();
    workOutTitleFieldTextController?.dispose();

    workOutDescriptionFieldFocusNode?.dispose();
    workOutDescriptionFieldTextController?.dispose();

    durationFocusNode?.dispose();
    durationTextController?.dispose();

    workoutFocusNode?.dispose();
    workoutTextController?.dispose();

    workoutCautionDetailsFocusNode?.dispose();
    workoutCautionDetailsTextController?.dispose();

    generalDescriptionSummaryFocusNode?.dispose();
    generalDescriptionSummaryTextController?.dispose();

    generalKeyFeaturesSummaryFocusNode?.dispose();
    generalKeyFeaturesSummaryTextController?.dispose();

    generalNotesSummaryFocusNode?.dispose();
    generalNotesSummaryTextController?.dispose();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter3?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
