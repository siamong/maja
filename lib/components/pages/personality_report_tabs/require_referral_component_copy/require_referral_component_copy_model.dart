import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/green_check_chip/green_check_chip_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab/premium_report_tab_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'require_referral_component_copy_widget.dart'
    show RequireReferralComponentCopyWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RequireReferralComponentCopyModel
    extends FlutterFlowModel<RequireReferralComponentCopyWidget> {
  ///  Local state fields for this component.

  int? referralCount;

  ///  State fields for stateful widgets in this component.

  // Model for PremiumReportTab component.
  late PremiumReportTabModel premiumReportTabModel;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel1;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel2;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel3;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel4;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel5;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel6;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel7;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel8;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel9;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel10;

  @override
  void initState(BuildContext context) {
    premiumReportTabModel = createModel(context, () => PremiumReportTabModel());
    greenCheckChipModel1 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel2 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel3 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel4 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel5 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel6 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel7 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel8 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel9 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel10 = createModel(context, () => GreenCheckChipModel());
  }

  @override
  void dispose() {
    premiumReportTabModel.dispose();
    greenCheckChipModel1.dispose();
    greenCheckChipModel2.dispose();
    greenCheckChipModel3.dispose();
    greenCheckChipModel4.dispose();
    greenCheckChipModel5.dispose();
    greenCheckChipModel6.dispose();
    greenCheckChipModel7.dispose();
    greenCheckChipModel8.dispose();
    greenCheckChipModel9.dispose();
    greenCheckChipModel10.dispose();
  }
}
