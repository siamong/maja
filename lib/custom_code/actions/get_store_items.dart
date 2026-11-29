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

Future<List<StoreItemRow>> getStoreItems(
  List<String>? ages,
  String? genderSelected,
  List<int>? constitutionSelected,
  List<String>? tagsSelected,
  String? category,
  List<int>? genPersonalitySelected,
) async {
  // Add your function code here!
  final supabase = Supabase.instance.client;
  PostgrestFilterBuilder<List<Map<String, dynamic>>> query =
      supabase.from("store_item").select('*');
  if (ages?.isNotEmpty ?? false) {
    query = query.overlaps("age_group", List<String>.from(ages!));
  }
  if (genderSelected != null && genderSelected.isNotEmpty) {
    query = query.eq("gender", genderSelected);
  }
  if (constitutionSelected?.isNotEmpty ?? false) {
    query =
        query.overlaps("constitution", List<int>.from(constitutionSelected!));
  }
  if (genPersonalitySelected?.isNotEmpty ?? false) {
    query = query.overlaps(
        "general_personality_ids", List<int>.from(genPersonalitySelected!));
  }
  if (tagsSelected?.isNotEmpty ?? false) {
    query = query.contains("tags", List<String>.from(tagsSelected!));
  }
  if (category != null) {
    query = query.contains("categories", [category]);
  }
  final result = await query;
  return result.map((e) => StoreItemRow(e)).toList();
}
