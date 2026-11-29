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

// Future<int> getUsersCount(
//   String? search,
// ) async {
//   // Add your function code here!

//   final supabase = Supabase.instance.client;

//   // Fetch data from Supabase with the adjusted offset and limit
//   final query = supabase.from('users').select('*');

//   PostgrestTransformBuilder<List<Map<String, dynamic>>> queryWithRange;

//   if (search != null && search.isNotEmpty) {
//     queryWithRange = query.ilike('name', '%$search%');
//   } else {
//     queryWithRange = query;
//   }

//   final response = await queryWithRange.count(CountOption.exact);

//   return response.count;
// }

Future<int> getUsersWithReferralsAndSpecificPersonalityCount(
  String? search,
  DateTime? startAt,
  DateTime? endAt,
  List<int>? specificPersonalityFilter,
) async {
  final supabase = Supabase.instance.client;

  // Fetch data from Supabase
  var queryWithRange =
      supabase.from('user_with_referrals_and_specific_personality').select('*');

  // Apply search filter if provided
  if (search != null && search.isNotEmpty) {
    queryWithRange = queryWithRange.ilike('user_name', '%$search%');
  }

  // Apply startAt and endAt filters if provided
  if (startAt != null) {
    queryWithRange =
        queryWithRange.gte('created_at', startAt.toIso8601String());
  }

  if (endAt != null) {
    queryWithRange = queryWithRange.lte('created_at', endAt.toIso8601String());
  }

  if (specificPersonalityFilter != null &&
      specificPersonalityFilter.isNotEmpty) {
    queryWithRange =
        queryWithRange.inFilter('personality_id', specificPersonalityFilter);
  }

  // Get the exact count
  final response = await queryWithRange.count(CountOption.exact);

  return response.count;
}
