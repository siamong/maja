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

Future<int> getUsersCount() async {
  // get number of users for supabase

  final supabase = Supabase.instance.client;

// Fetch the count of users directly from the database
  // HEAD request: returns only the row count, never the user rows themselves.
  final count = await supabase.from('users').count(CountOption.exact);

  return count + 1000;
}
