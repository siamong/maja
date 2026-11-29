import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Supabase Group Code

class SupabaseGroup {
  static String getBaseUrl() =>
      'https://fbnrwitpeoccobpqkzxw.supabase.co/rest/v1/';
  static Map<String, String> headers = {};
}

/// End Supabase Group Code

class SendKakaoNotificationCall {
  static Future<ApiCallResponse> call({
    String? subject1 = '',
    String? receiver1 = '',
    String? recvname1 = '',
    int? count = 0,
  }) async {
    final ffApiRequestBody = '''
{
  "subject_1": ${subject1 == null ? 'null' : '"${escapeStringForJson(subject1)}"'},
  "receiver_1": ${receiver1 == null ? 'null' : '"${escapeStringForJson(receiver1)}"'},
  "recvname_1": ${recvname1 == null ? 'null' : '"${escapeStringForJson(recvname1)}"'},
  "count": ${count == null ? 'null' : '"${count}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SendKakaoNotification',
      apiUrl:
          'https://maja-kakao-notification-887334039540.asia-northeast3.run.app/sendKakaoNotification',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'bearer \$(gcloud auth print-identity-token)',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteUserCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'deleteUser',
      apiUrl:
          'https://fbnrwitpeoccobpqkzxw.supabase.co/functions/v1/delete-user',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SupabaseStoreItemsCall {
  static Future<ApiCallResponse> call({
    int? offset = 0,
    int? limit = 35,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Supabase Store Items',
      apiUrl:
          'https://fbnrwitpeoccobpqkzxw.supabase.co/rest/v1/store_item?select=*',
      callType: ApiCallType.GET,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
      },
      params: {
        'limit': limit,
        'offset': offset,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? krwPrice(dynamic response) => (getJsonField(
        response,
        r'''$[:].krw_price''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List? categories(dynamic response) => getJsonField(
        response,
        r'''$[:].categories''',
        true,
      ) as List?;
}

class SupabaseStoreItemsCountCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Supabase Store Items Count',
      apiUrl:
          'https://fbnrwitpeoccobpqkzxw.supabase.co/rest/v1/store_item?select=id.count()',
      callType: ApiCallType.GET,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].count''',
      ));
}

class SupabaseStoreUsersCountCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Supabase Store Users Count',
      apiUrl:
          'https://fbnrwitpeoccobpqkzxw.supabase.co/rest/v1/users?select=id.count()',
      callType: ApiCallType.GET,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].count''',
      ));
}

class SupabaseStoreReviewsCountCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'Supabase Store Reviews Count',
      apiUrl:
          'https://fbnrwitpeoccobpqkzxw.supabase.co/rest/v1/reviews?select=id.count()',
      callType: ApiCallType.GET,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZibnJ3aXRwZW9jY29icHFrenh3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjk4NDk5NzYsImV4cCI6MjA0NTQyNTk3Nn0.R6EagBE_2-SASPfzVQI5goSVmmz3P_OcDEr-ikKLLVU',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].count''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
