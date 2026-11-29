import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/components/terms_and_policy/terms_and_policy_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'survey_form_widget.dart' show SurveyFormWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SurveyFormModel extends FlutterFlowModel<SurveyFormWidget> {
  ///  Local state fields for this page.

  bool foundReferrer = false;

  String? defaultReferrerCode;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // State field(s) for TextField_ReferralCode widget.
  FocusNode? textFieldReferralCodeFocusNode;
  TextEditingController? textFieldReferralCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldReferralCodeTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? referrerExists;
  // State field(s) for NoReferral_Checkbox widget.
  bool? noReferralCheckboxValue;
  // Stores action output result for [Backend Call - Query Rows] action in Text widget.
  List<UsersRow>? defaultReferrer;
  // State field(s) for TextField_Name widget.
  FocusNode? textFieldNameFocusNode;
  TextEditingController? textFieldNameTextController;
  String? Function(BuildContext, String?)? textFieldNameTextControllerValidator;
  // State field(s) for TextField_Phone widget.
  FocusNode? textFieldPhoneFocusNode;
  TextEditingController? textFieldPhoneTextController;
  String? Function(BuildContext, String?)?
      textFieldPhoneTextControllerValidator;
  String? _textFieldPhoneTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp('[0-9+]').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for TextField_Email widget.
  FocusNode? textFieldEmailFocusNode;
  TextEditingController? textFieldEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailTextControllerValidator;
  String? _textFieldEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return '이메일 형식이 맞지 않습니다.';
    }
    return null;
  }

  // State field(s) for Textfield_BirthYear widget.
  FocusNode? textfieldBirthYearFocusNode;
  TextEditingController? textfieldBirthYearTextController;
  String? Function(BuildContext, String?)?
      textfieldBirthYearTextControllerValidator;
  String? _textfieldBirthYearTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '출생년도를 입력하세요. is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for GenderDropDown widget.
  String? genderDropDownValue;
  FormFieldController<String>? genderDropDownValueController;
  // State field(s) for TextField_Height widget.
  FocusNode? textFieldHeightFocusNode;
  TextEditingController? textFieldHeightTextController;
  String? Function(BuildContext, String?)?
      textFieldHeightTextControllerValidator;
  // State field(s) for TextField_Weight widget.
  FocusNode? textFieldWeightFocusNode;
  TextEditingController? textFieldWeightTextController;
  String? Function(BuildContext, String?)?
      textFieldWeightTextControllerValidator;
  // State field(s) for DropDown_City widget.
  String? dropDownCityValue;
  FormFieldController<String>? dropDownCityValueController;
  // State field(s) for DropDown_Region widget.
  String? dropDownRegionValue;
  FormFieldController<String>? dropDownRegionValueController;
  // State field(s) for PolicyCheckbox widget.
  bool? policyCheckboxValue;
  // Stores action output result for [Validate Form] action in Container widget.
  bool? isValidated;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referrerResult2;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referredPeople2;
  // Stores action output result for [Backend Call - API (SendKakaoNotification)] action in Container widget.
  ApiCallResponse? kakaoNotification2;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referrerResult1;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<UsersRow>? referredPeople;
  // Stores action output result for [Backend Call - API (SendKakaoNotification)] action in Container widget.
  ApiCallResponse? kakaoNotification;
  // Stores action output result for [Backend Call - API (SendKakaoNotification)] action in Container widget.
  ApiCallResponse? apiResult9bv;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
    textFieldPhoneTextControllerValidator =
        _textFieldPhoneTextControllerValidator;
    textFieldEmailTextControllerValidator =
        _textFieldEmailTextControllerValidator;
    textfieldBirthYearTextControllerValidator =
        _textfieldBirthYearTextControllerValidator;
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
    textFieldReferralCodeFocusNode?.dispose();
    textFieldReferralCodeTextController?.dispose();

    textFieldNameFocusNode?.dispose();
    textFieldNameTextController?.dispose();

    textFieldPhoneFocusNode?.dispose();
    textFieldPhoneTextController?.dispose();

    textFieldEmailFocusNode?.dispose();
    textFieldEmailTextController?.dispose();

    textfieldBirthYearFocusNode?.dispose();
    textfieldBirthYearTextController?.dispose();

    textFieldHeightFocusNode?.dispose();
    textFieldHeightTextController?.dispose();

    textFieldWeightFocusNode?.dispose();
    textFieldWeightTextController?.dispose();
  }
}
