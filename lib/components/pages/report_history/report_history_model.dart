import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/empty_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'report_history_widget.dart' show ReportHistoryWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReportHistoryModel extends FlutterFlowModel<ReportHistoryWidget> {
  ///  Local state fields for this page.

  SpecificPersonalityRow? specificPersonality;

  GeneralPersonalityRow? generalPersonality;

  ///  State fields for stateful widgets in this page.

  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    bottomBannerLessThan3RefModel.dispose();
    sideNavigationModel.dispose();
  }
}
