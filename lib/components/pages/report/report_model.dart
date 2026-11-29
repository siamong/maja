import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/pages/personality_report_tabs/basic_report_tab/basic_report_tab_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab/premium_report_tab_widget.dart';
import '/components/pages/personality_report_tabs/require_referral_component/require_referral_component_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'report_widget.dart' show ReportWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReportModel extends FlutterFlowModel<ReportWidget> {
  ///  Local state fields for this page.

  SpecificPersonalityRow? specificPersonality;

  GeneralPersonalityRow? generalPersonality;

  bool showPremium = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in report widget.
  List<ResponsesRow>? resultingResponseForCurrent;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for BasicReportTab component.
  late BasicReportTabModel basicReportTabModel;
  // Model for RequireReferralComponent component.
  late RequireReferralComponentModel requireReferralComponentModel;
  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    basicReportTabModel = createModel(context, () => BasicReportTabModel());
    requireReferralComponentModel =
        createModel(context, () => RequireReferralComponentModel());
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    basicReportTabModel.dispose();
    requireReferralComponentModel.dispose();
    bottomBannerLessThan3RefModel.dispose();
    sideNavigationModel.dispose();
  }
}
