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

import 'package:supabase_flutter/supabase_flutter.dart';

Future<dynamic?> handleAuthCallback() async {
  // Add your function code here!

  final supabase = SupaFlow.client;

  final currentUser = await supabase.auth.currentUser;
  final userSession = await supabase.auth.currentSession;

  // No session (plain visit, not a login redirect): nothing to handle.
  if (userSession == null || currentUser == null) {
    return null;
  }

  final accessToken = userSession.accessToken;
  final expiresAt = userSession.expiresAt;
  final refreshToken = userSession.refreshToken;

  final result = {
    'accessToken': accessToken,
    'expiresAt': expiresAt,
    'refreshToken': refreshToken,
    'userId': currentUser?.id,
    'email': currentUser?.email,
  };

  return result;
}
