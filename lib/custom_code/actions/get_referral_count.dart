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

Future<int> getReferralCount() async {
  // Add your function code here!

  final supabase = Supabase.instance.client;

  final userId = supabase.auth.currentUser!.id;

  // Temporary
  // const userId = '123e4567-e89b-12d3-a456-426614174000';
  // const userId = '70672eaf-73a1-41e7-a5ae-a722807c083e';

  final response = await supabase
      .from("users")
      // .select("id", const FetchOptions(count: CountOption.exact, head: true))
      .count(CountOption.exact)
      .eq("referrer_id", userId);

  // Get the count from the headers
  // TODO cleanup old code:
  // final int count = (response.count ?? 0) as int;

  return response;
}
