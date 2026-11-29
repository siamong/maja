import '/backend/supabase/supabase.dart';
import '/components/about_constitution_component/about_constitution_component_widget.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/footer_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'about_widget.dart' show AboutWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AboutModel extends FlutterFlowModel<AboutWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for footer component.
  late FooterModel footerModel1;
  // Model for footer component.
  late FooterModel footerModel2;
  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;

  @override
  void initState(BuildContext context) {
    footerModel1 = createModel(context, () => FooterModel());
    footerModel2 = createModel(context, () => FooterModel());
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
    sideNavigationModel = createModel(context, () => SideNavigationModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    footerModel1.dispose();
    footerModel2.dispose();
    bottomBannerLessThan3RefModel.dispose();
    sideNavigationModel.dispose();
  }
}
