import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/pages/personality_report_tabs/basic_report_tab/basic_report_tab_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'report_about_widget.dart' show ReportAboutWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReportAboutModel extends FlutterFlowModel<ReportAboutWidget> {
  ///  Local state fields for this page.

  SpecificPersonalityRow? specificPersonality;

  GeneralPersonalityRow? generalPersonality;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for BasicReportTab component.
  late BasicReportTabModel basicReportTabModel;
  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    basicReportTabModel = createModel(context, () => BasicReportTabModel());
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    basicReportTabModel.dispose();
    bottomBannerLessThan3RefModel.dispose();
    sideNavigationModel.dispose();
  }
}
