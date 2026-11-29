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

Future<double> computeGeneralPersonality(
  int generalPersonalityId,
  int aPoints,
  int bPoints,
  int cPoints,
  int dPoints,
  int ePoints,
  int fPoints,
) async {
  // Add your function code here!

  double probability;
  double total = 0.0;

  final supabase = Supabase.instance.client;

  final generalPersonalityRows = await supabase
      .from('specific_personality')
      .select()
      .eq('general_personality', generalPersonalityId);

  for (final row in generalPersonalityRows) {
    final SpecificPersonalityRow specificPersonality =
        SpecificPersonalityRow(row);

    final specificProbability = computeForSpecificPersonalityProbability(
      aPoints,
      bPoints,
      cPoints,
      dPoints,
      ePoints,
      fPoints,
      specificPersonality,
    );

    total += specificProbability;
  }
  probability = total / generalPersonalityRows.length;
  return probability;
}
