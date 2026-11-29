import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'review_create_dialog_widget.dart' show ReviewCreateDialogWidget;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReviewCreateDialogModel
    extends FlutterFlowModel<ReviewCreateDialogWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for content widget.
  FocusNode? contentFocusNode1;
  TextEditingController? contentTextController1;
  String? Function(BuildContext, String?)? contentTextController1Validator;
  // State field(s) for content widget.
  FocusNode? contentFocusNode2;
  TextEditingController? contentTextController2;
  String? Function(BuildContext, String?)? contentTextController2Validator;
  String? _contentTextController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for RatingBar widget.
  double? ratingBarValue;

  @override
  void initState(BuildContext context) {
    contentTextController2Validator = _contentTextController2Validator;
  }

  @override
  void dispose() {
    contentFocusNode1?.dispose();
    contentTextController1?.dispose();

    contentFocusNode2?.dispose();
    contentTextController2?.dispose();
  }
}
