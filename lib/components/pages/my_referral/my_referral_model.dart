import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'my_referral_widget.dart' show MyReferralWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyReferralModel extends FlutterFlowModel<MyReferralWidget> {
  ///  Local state fields for this page.

  String? referralCode;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in myReferral widget.
  List<UsersRow>? userResult;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<UsersRow>? updatedUser;
  // State field(s) for DropDown widget.
  int? dropDownValue;
  FormFieldController<int>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    bottomBannerLessThan3RefModel.dispose();
    sideNavigationModel.dispose();
  }
}
