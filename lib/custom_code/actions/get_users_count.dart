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
  // Read the total from the public_stats view: visitors cannot read the
  // users table itself (row level security).
  final row = await supabase.from('public_stats').select('user_count').single();
  final count = (row['user_count'] as num?)?.toInt() ?? 0;

  return count + 1000;
}
