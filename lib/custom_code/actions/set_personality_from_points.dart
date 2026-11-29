// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future setPersonalityFromPoints(List<String> points) async {
  final a = FFAppState().dashboardPoints.aHan;
  final b = FFAppState().dashboardPoints.bYeol;
  final c = FFAppState().dashboardPoints.cJo;
  final d = FFAppState().dashboardPoints.dSeub;

  // set points for e and f
  final e = FFAppState().dashboardPoints.ePoints = countPoints(points, 'E');
  final f = FFAppState().dashboardPoints.fPoints = countPoints(points, 'F');

  final aOrB = a > b ? 'A' : 'B';
  final cOrD = c > d ? 'C' : 'D';
  final eOrF = e > f ? 'E' : 'F';

  final supabase = Supabase.instance.client;

  final eData = await supabase
      .from("specific_personality")
      .select()
      .eq("a_or_b", aOrB)
      .eq("c_or_d", cOrD)
      .eq("e_or_f", 'E')
      .single();

  final fData = await supabase
      .from("specific_personality")
      .select()
      .eq("a_or_b", aOrB)
      .eq("c_or_d", cOrD)
      .eq("e_or_f", 'F')
      .single();

  FFAppState().specificPersonalityE = eData['id'];
  FFAppState().specificPersonalityF = fData['id'];

  FFAppState().specificPersonalityId = eOrF == 'E'
      ? FFAppState().specificPersonalityE
      : FFAppState().specificPersonalityF;

  FFAppState().generalPersonalityId =
      eOrF == 'E' ? eData['general_personality'] : fData['general_personality'];

  debugPrint("=========>> RESPONSE:${eData} , ${fData}");
}
