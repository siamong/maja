import '/auth/custom_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/green_check_chip/green_check_chip_widget.dart';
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
import 'home_widget.dart' show HomeWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  int userTotalCount = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getUsersCount] action in home widget.
  int? usersCount;
  // Stores action output result for [Custom Action - handleAuthCallback] action in home widget.
  dynamic? userSession;
  // Stores action output result for [Backend Call - Query Rows] action in home widget.
  List<UsersRow>? currentUser1;
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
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
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel11;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel12;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel13;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel14;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel15;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel16;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel17;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel18;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel19;
  // Model for GreenCheckChip component.
  late GreenCheckChipModel greenCheckChipModel20;
  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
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
    greenCheckChipModel11 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel12 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel13 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel14 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel15 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel16 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel17 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel18 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel19 = createModel(context, () => GreenCheckChipModel());
    greenCheckChipModel20 = createModel(context, () => GreenCheckChipModel());
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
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
    greenCheckChipModel11.dispose();
    greenCheckChipModel12.dispose();
    greenCheckChipModel13.dispose();
    greenCheckChipModel14.dispose();
    greenCheckChipModel15.dispose();
    greenCheckChipModel16.dispose();
    greenCheckChipModel17.dispose();
    greenCheckChipModel18.dispose();
    greenCheckChipModel19.dispose();
    greenCheckChipModel20.dispose();
    bottomBannerLessThan3RefModel.dispose();
  }
}
