import '/auth/custom_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'authcallback_widget.dart' show AuthcallbackWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AuthcallbackModel extends FlutterFlowModel<AuthcallbackWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - handleAuthCallback] action in authcallback widget.
  dynamic? result;
  // Stores action output result for [Backend Call - Query Rows] action in authcallback widget.
  List<UsersRow>? currentUser1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
