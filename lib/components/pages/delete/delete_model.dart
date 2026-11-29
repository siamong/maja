import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'delete_widget.dart' show DeleteWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class DeleteModel extends FlutterFlowModel<DeleteWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // State field(s) for ReferralCodeField widget.
  FocusNode? referralCodeFieldFocusNode;
  TextEditingController? referralCodeFieldTextController;
  late MaskTextInputFormatter referralCodeFieldMask;
  String? Function(BuildContext, String?)?
      referralCodeFieldTextControllerValidator;
  String? _referralCodeFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '이름을 입력해주세요';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referrerResult;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referredPeople;
  // Stores action output result for [Backend Call - API (SendKakaoNotification)] action in Container widget.
  ApiCallResponse? apiResult9bv;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
    referralCodeFieldTextControllerValidator =
        _referralCodeFieldTextControllerValidator;
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
    referralCodeFieldFocusNode?.dispose();
    referralCodeFieldTextController?.dispose();
  }
}
