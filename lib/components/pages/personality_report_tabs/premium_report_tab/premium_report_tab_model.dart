import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/meal_caution_component/meal_caution_component_widget.dart';
import '/components/meal_table_component/meal_table_component_widget.dart';
import '/components/premium_characteristic_component/premium_characteristic_component_widget.dart';
import '/components/premium_key_features_component/premium_key_features_component_widget.dart';
import '/components/work_out_plan_component/work_out_plan_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'premium_report_tab_widget.dart' show PremiumReportTabWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PremiumReportTabModel extends FlutterFlowModel<PremiumReportTabWidget> {
  ///  Local state fields for this component.

  GeneralPersonalityRow? generalPersonality;

  SpecificPersonalityRow? specificPersonality;

  SpecificPersonalityPremiumRow? specificPersonalityPremium;

  String? reviewPremium;

  int? rating = 0;

  int personalityTabBar = 0;

  int mealPlanTabBar = 0;

  int workOutTabBar = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Query Rows] action in PremiumReportTab widget.
  List<SpecificPersonalityRow>? specificPersonalityResult1;
  // Stores action output result for [Backend Call - Query Rows] action in PremiumReportTab widget.
  List<GeneralPersonalityRow>? generalPersonalityResult1;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for PremiumKeyFeaturesComponent component.
  late PremiumKeyFeaturesComponentModel premiumKeyFeaturesComponentModel;
  // Model for PremiumCharacteristicComponent component.
  late PremiumCharacteristicComponentModel premiumCharacteristicComponentModel2;
  // State field(s) for MealPlanTabBar widget.
  TabController? mealPlanTabBarController;
  int get mealPlanTabBarCurrentIndex =>
      mealPlanTabBarController != null ? mealPlanTabBarController!.index : 0;
  int get mealPlanTabBarPreviousIndex => mealPlanTabBarController != null
      ? mealPlanTabBarController!.previousIndex
      : 0;

  // Model for MealTableComponent component.
  late MealTableComponentModel mealTableComponentModel;
  // Model for MealCautionComponent component.
  late MealCautionComponentModel mealCautionComponentModel;
  // State field(s) for WorkOutPlanTabBar widget.
  TabController? workOutPlanTabBarController;
  int get workOutPlanTabBarCurrentIndex => workOutPlanTabBarController != null
      ? workOutPlanTabBarController!.index
      : 0;
  int get workOutPlanTabBarPreviousIndex => workOutPlanTabBarController != null
      ? workOutPlanTabBarController!.previousIndex
      : 0;

  // Model for WorkOutPlanComponent component.
  late WorkOutPlanComponentModel workOutPlanComponentModel;
  // State field(s) for TextField_Review_Premium widget.
  FocusNode? textFieldReviewPremiumFocusNode;
  TextEditingController? textFieldReviewPremiumTextController;
  String? Function(BuildContext, String?)?
      textFieldReviewPremiumTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ReviewsRow>? review;

  @override
  void initState(BuildContext context) {
    premiumKeyFeaturesComponentModel =
        createModel(context, () => PremiumKeyFeaturesComponentModel());
    premiumCharacteristicComponentModel2 =
        createModel(context, () => PremiumCharacteristicComponentModel());
    mealTableComponentModel =
        createModel(context, () => MealTableComponentModel());
    mealCautionComponentModel =
        createModel(context, () => MealCautionComponentModel());
    workOutPlanComponentModel =
        createModel(context, () => WorkOutPlanComponentModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    premiumKeyFeaturesComponentModel.dispose();
    premiumCharacteristicComponentModel2.dispose();
    mealPlanTabBarController?.dispose();
    mealTableComponentModel.dispose();
    mealCautionComponentModel.dispose();
    workOutPlanTabBarController?.dispose();
    workOutPlanComponentModel.dispose();
    textFieldReviewPremiumFocusNode?.dispose();
    textFieldReviewPremiumTextController?.dispose();
  }
}
