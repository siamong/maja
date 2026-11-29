import '/auth/custom_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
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
import 'survey_form_edit_widget.dart' show SurveyFormEditWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SurveyFormEditModel extends FlutterFlowModel<SurveyFormEditWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // State field(s) for TextField_Name widget.
  FocusNode? textFieldNameFocusNode;
  TextEditingController? textFieldNameTextController;
  String? Function(BuildContext, String?)? textFieldNameTextControllerValidator;
  String? _textFieldNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '이름을 입력해주세요';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for TextField_Phone widget.
  FocusNode? textFieldPhoneFocusNode;
  TextEditingController? textFieldPhoneTextController;
  String? Function(BuildContext, String?)?
      textFieldPhoneTextControllerValidator;
  // State field(s) for TextField_Email widget.
  FocusNode? textFieldEmailFocusNode;
  TextEditingController? textFieldEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailTextControllerValidator;
  // State field(s) for TextField_BirthYear_YYYY widget.
  FocusNode? textFieldBirthYearYYYYFocusNode;
  TextEditingController? textFieldBirthYearYYYYTextController;
  String? Function(BuildContext, String?)?
      textFieldBirthYearYYYYTextControllerValidator;
  String? _textFieldBirthYearYYYYTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'phone is required';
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
  // Stores action output result for [Validate Form] action in Container widget.
  bool? isValidated;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
    textFieldNameTextControllerValidator =
        _textFieldNameTextControllerValidator;
    textFieldBirthYearYYYYTextControllerValidator =
        _textFieldBirthYearYYYYTextControllerValidator;
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
    textFieldNameFocusNode?.dispose();
    textFieldNameTextController?.dispose();

    textFieldPhoneFocusNode?.dispose();
    textFieldPhoneTextController?.dispose();

    textFieldEmailFocusNode?.dispose();
    textFieldEmailTextController?.dispose();

    textFieldBirthYearYYYYFocusNode?.dispose();
    textFieldBirthYearYYYYTextController?.dispose();

    textFieldHeightFocusNode?.dispose();
    textFieldHeightTextController?.dispose();

    textFieldWeightFocusNode?.dispose();
    textFieldWeightTextController?.dispose();
  }
}
