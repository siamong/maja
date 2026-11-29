import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/footer_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab/premium_report_tab_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab_not_subscribed/premium_report_tab_not_subscribed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'require_referral_component_widget.dart'
    show RequireReferralComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RequireReferralComponentModel
    extends FlutterFlowModel<RequireReferralComponentWidget> {
  ///  Local state fields for this component.

  int? referralCount;

  ///  State fields for stateful widgets in this component.

  // Model for PremiumReportTab component.
  late PremiumReportTabModel premiumReportTabModel1;
  // Model for PremiumReportTab component.
  late PremiumReportTabModel premiumReportTabModel2;
  // Model for PremiumReportTab_NotSubscribed component.
  late PremiumReportTabNotSubscribedModel premiumReportTabNotSubscribedModel;
  // Model for footer component.
  late FooterModel footerModel;

  @override
  void initState(BuildContext context) {
    premiumReportTabModel1 =
        createModel(context, () => PremiumReportTabModel());
    premiumReportTabModel2 =
        createModel(context, () => PremiumReportTabModel());
    premiumReportTabNotSubscribedModel =
        createModel(context, () => PremiumReportTabNotSubscribedModel());
    footerModel = createModel(context, () => FooterModel());
  }

  @override
  void dispose() {
    premiumReportTabModel1.dispose();
    premiumReportTabModel2.dispose();
    premiumReportTabNotSubscribedModel.dispose();
    footerModel.dispose();
  }
}
