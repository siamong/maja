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

Future<List<StoreItemWithNumOfClicksRow>> getAdminStoreItems(
  int limit,
  int page,
  String? search,
  List<String>? categories,
  List<int>? generalPersonalityIds,
) async {
  final supabase = Supabase.instance.client;
  final startAt = page * limit;
  final endAt = (page + 1) * limit;
  // Fetch data from Supabase with the adjusted offset and limit
  var query = supabase.from('store_item_with_num_of_clicks').select('*');
  if (search != null && search.isNotEmpty) {
    query = query.or('name.ilike.%$search%,details.ilike.%$search%');
  }
  if (categories != null && categories.isNotEmpty) {
    query = query.overlaps("categories", categories);
  }
  if (generalPersonalityIds != null && generalPersonalityIds.isNotEmpty) {
    query = query.overlaps("general_personality_ids", generalPersonalityIds);
  }
  final queryWithRange =
      query.range(startAt, endAt).order("created_at", ascending: false);
  final response = await queryWithRange;
  // Map the response to a list of StoreItemRow
  return response.map((val) => StoreItemWithNumOfClicksRow(val)).toList();
}
