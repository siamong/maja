import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'genral_personality_bar_widget.dart' show GenralPersonalityBarWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class GenralPersonalityBarModel
    extends FlutterFlowModel<GenralPersonalityBarWidget> {
  ///  Local state fields for this component.

  double percentage = 0.0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - computeGeneralPersonality] action in GenralPersonalityBar widget.
  double? result;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
