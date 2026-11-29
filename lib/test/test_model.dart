import '/components/pages/personality_report_tabs/premium_report_tab_not_subscribed/premium_report_tab_not_subscribed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'test_widget.dart' show TestWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TestModel extends FlutterFlowModel<TestWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PremiumReportTab_NotSubscribed component.
  late PremiumReportTabNotSubscribedModel premiumReportTabNotSubscribedModel;

  @override
  void initState(BuildContext context) {
    premiumReportTabNotSubscribedModel =
        createModel(context, () => PremiumReportTabNotSubscribedModel());
  }

  @override
  void dispose() {
    premiumReportTabNotSubscribedModel.dispose();
  }
}
