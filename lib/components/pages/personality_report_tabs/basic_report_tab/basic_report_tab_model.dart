import '/auth/custom_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/characteristic_component/characteristic_component_widget.dart';
import '/components/footer_widget.dart';
import '/components/genral_personality_bar_widget.dart';
import '/components/green_check_chip/green_check_chip_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'basic_report_tab_widget.dart' show BasicReportTabWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class BasicReportTabModel extends FlutterFlowModel<BasicReportTabWidget> {
  ///  Local state fields for this component.

  GeneralPersonalityRow? generalPersonality;

  SpecificPersonalityRow? specificPersonality;

  int? shareItem;

  String reviewTextFieldCount = '0';

  int? ratingBasic = 0;

  int reportTab = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Query Rows] action in BasicReportTab widget.
  List<UsersLatestPersonalityRow>? specificPersonalityLatestResult;
  // Stores action output result for [Backend Call - Query Rows] action in BasicReportTab widget.
  List<SpecificPersonalityRow>? specificPersonalityResult;
  // Stores action output result for [Backend Call - Query Rows] action in BasicReportTab widget.
  List<GeneralPersonalityRow>? generalPersonalityResult;
  // Model for GenralPersonalityBar component.
  late GenralPersonalityBarModel genralPersonalityBarModel1;
  // Model for GenralPersonalityBar component.
  late GenralPersonalityBarModel genralPersonalityBarModel2;
  // State field(s) for TabBar_report widget.
  TabController? tabBarReportController;
  int get tabBarReportCurrentIndex =>
      tabBarReportController != null ? tabBarReportController!.index : 0;
  int get tabBarReportPreviousIndex => tabBarReportController != null
      ? tabBarReportController!.previousIndex
      : 0;

  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel1;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel2;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel3;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel4;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel5;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel6;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel7;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel8;
  // Model for CharacteristicComponent component.
  late CharacteristicComponentModel characteristicComponentModel9;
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
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersRow>? currUser;
  // State field(s) for TextField_Review_Test widget.
  FocusNode? textFieldReviewTestFocusNode;
  TextEditingController? textFieldReviewTestTextController;
  String? Function(BuildContext, String?)?
      textFieldReviewTestTextControllerValidator;
  String? _textFieldReviewTestTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '후기를 작성해주세요 is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ReviewsRow>? review;
  // Model for footer component.
  late FooterModel footerModel;

  @override
  void initState(BuildContext context) {
    genralPersonalityBarModel1 =
        createModel(context, () => GenralPersonalityBarModel());
    genralPersonalityBarModel2 =
        createModel(context, () => GenralPersonalityBarModel());
    characteristicComponentModel1 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel2 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel3 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel4 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel5 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel6 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel7 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel8 =
        createModel(context, () => CharacteristicComponentModel());
    characteristicComponentModel9 =
        createModel(context, () => CharacteristicComponentModel());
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
    textFieldReviewTestTextControllerValidator =
        _textFieldReviewTestTextControllerValidator;
    footerModel = createModel(context, () => FooterModel());
  }

  @override
  void dispose() {
    genralPersonalityBarModel1.dispose();
    genralPersonalityBarModel2.dispose();
    tabBarReportController?.dispose();
    characteristicComponentModel1.dispose();
    characteristicComponentModel2.dispose();
    characteristicComponentModel3.dispose();
    characteristicComponentModel4.dispose();
    characteristicComponentModel5.dispose();
    characteristicComponentModel6.dispose();
    characteristicComponentModel7.dispose();
    characteristicComponentModel8.dispose();
    characteristicComponentModel9.dispose();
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
    textFieldReviewTestFocusNode?.dispose();
    textFieldReviewTestTextController?.dispose();

    footerModel.dispose();
  }
}
