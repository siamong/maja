import '/backend/supabase/supabase.dart';
import '/components/footer_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab_not_subscribed/premium_report_tab_not_subscribed_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'premium_widget.dart' show PremiumWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PremiumModel extends FlutterFlowModel<PremiumWidget> {
  ///  Local state fields for this page.

  SpecificPersonalityRow? specificPersonality;

  GeneralPersonalityRow? generalPersonality;

  ///  State fields for stateful widgets in this page.

  // Model for PremiumReportTab_NotSubscribed component.
  late PremiumReportTabNotSubscribedModel premiumReportTabNotSubscribedModel;
  // Model for footer component.
  late FooterModel footerModel;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    premiumReportTabNotSubscribedModel =
        createModel(context, () => PremiumReportTabNotSubscribedModel());
    footerModel = createModel(context, () => FooterModel());
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    premiumReportTabNotSubscribedModel.dispose();
    footerModel.dispose();
    sideNavigationModel.dispose();
  }
}
