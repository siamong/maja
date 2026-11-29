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

Future<List<ReviewWithUserDataRow>> getReviews(
  int limit,
  int offset,
  String? search,
) async {
  // Add your function code here!

  final supabase = Supabase.instance.client;

  // Fetch data from Supabase with the adjusted offset and limit
  var query = supabase.from('review_with_user_data').select('*');

  if (search != null && search.isNotEmpty) {
    query = query.or('name.ilike.%$search%,content.ilike.%$search%');
  }

  final queryWithRange = query.range(offset, offset + limit - 1);

  final response = await queryWithRange.order("created_at");

  // Map the response to a list of UsersRow
  return response.map((e) => ReviewWithUserDataRow(e)).toList();
}
