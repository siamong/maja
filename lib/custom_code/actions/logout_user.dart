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

import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:html' as html; // For browser-specific functionality (only for web)

Future logoutUser() async {
  // Clear SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  // Clear browser storage if running on the web
  if (kIsWeb) {
    clearBrowserStorage();
  }

  // Additional logout logic (e.g., Firebase logout, navigation, etc.)
  print("User logged out and all data cleared.");
}

void clearBrowserStorage() {
  // Clear localStorage
  html.window.localStorage.clear();

  // Clear sessionStorage
  html.window.sessionStorage.clear();

  // Clear cookies
  var cookies = html.document.cookie?.split('; ') ?? [];
  for (var cookie in cookies) {
    var key = cookie.split('=').first;
    html.document.cookie =
        '$key=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/';
  }
}
