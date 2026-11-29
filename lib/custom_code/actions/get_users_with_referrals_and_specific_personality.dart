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

// Future<List<UsersRow>> getUsers(
//   int limit,
//   int offset,
//   int totalRows,
//   String? search,
//   DateTime? startAt,
//   DateTime? endAt,
// ) async {
//   // Add your function code here!

//   final supabase = Supabase.instance.client;

//   // Fetch data from Supabase with the adjusted offset and limit
//   final query = supabase.from('users').select('*');

//   PostgrestTransformBuilder<List<Map<String, dynamic>>> queryWithRange;

//   if (search != null && search.isNotEmpty) {
//     queryWithRange =
//         query.ilike('name', '%$search%').range(offset, offset + limit - 1);
//   } else {
//     queryWithRange = query.range(offset, offset + limit - 1);
//   }

//   // PostgrestTransformBuilder<List<Map<String, dynamic>>> queryWithTime;
//   // if (startAt != null) {
//   //   queryWithRange = queryWithRange.gte('created_at', startAt);
//   // }

//   // if (endAt != null) {
//   //   queryWithRange = queryWithRange.lte('created_at', endAt);
//   // }

//   final response = await queryWithRange.order("created_at", ascending: false);

//   // Map the response to a list of UsersRow
//   return response.map((val) => UsersRow(val)).toList();

//   // return response.map(UsersTable().createRow).toList();
// }

Future<List<UserWithReferralsAndSpecificPersonalityRow>>
    getUsersWithReferralsAndSpecificPersonality(
  int limit,
  int offset,
  String? search,
  DateTime? startAt,
  DateTime? endAt,
  String? sort,
  List<int>? specificPersonalityFilter,
) async {
  final supabase = Supabase.instance.client;

  // Fetch data from Supabase with the adjusted offset and limit
  var query =
      supabase.from('user_with_referrals_and_specific_personality').select('*');

  // Apply search filter
  if (search != null && search.isNotEmpty) {
    query = query.ilike('user_name', '%$search%');
  }

  // Apply date range filters
  if (startAt != null) {
    query = query.gte('created_at', startAt.toIso8601String());
  }

  if (endAt != null) {
    query = query.lte('created_at', endAt.toIso8601String());
  }

  if (specificPersonalityFilter != null &&
      specificPersonalityFilter.isNotEmpty) {
    query = query.inFilter('personality_id', specificPersonalityFilter);
  }

  final order = sort != null && sort.isNotEmpty ? sort : 'created_at';

  // Apply range and sorting
  final queryWithRange = query
      .range(
        offset,
        offset + limit - 1,
      )
      .order(
        order,
        ascending: false,
      );

  final response = await queryWithRange;

  // Map the response to a list of UsersRow
  return response
      .map((val) => UserWithReferralsAndSpecificPersonalityRow(val))
      .toList();
}
