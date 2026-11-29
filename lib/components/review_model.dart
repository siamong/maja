import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'review_widget.dart' show ReviewWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReviewModel extends FlutterFlowModel<ReviewWidget> {
  ///  Local state fields for this component.

  int ratingBasic = 0;

  String reviewText = '후기를 작성해주세요';

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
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
  List<ReviewsRow>? reviews;

  @override
  void initState(BuildContext context) {
    textFieldReviewTestTextControllerValidator =
        _textFieldReviewTestTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldReviewTestFocusNode?.dispose();
    textFieldReviewTestTextController?.dispose();
  }
}
