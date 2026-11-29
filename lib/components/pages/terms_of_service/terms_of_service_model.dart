import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'terms_of_service_widget.dart' show TermsOfServiceWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TermsOfServiceModel extends FlutterFlowModel<TermsOfServiceWidget> {
  ///  Local state fields for this page.

  SpecificPersonalityRow? specificPersonality;

  GeneralPersonalityRow? generalPersonality;

  ///  State fields for stateful widgets in this page.

  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
    tabBarController?.dispose();
  }
}
