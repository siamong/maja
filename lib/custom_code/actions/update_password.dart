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

Future<bool?> updatePassword(String newPassword) async {
  final supabaseClient = Supabase.instance.client;

  try {
    // Update the user's password
    await supabaseClient.auth.updateUser(UserAttributes(password: newPassword));

    return true;
  } catch (error) {
    return false;
  }
}
