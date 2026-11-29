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

import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart' as kakao;

Future initKakao() async {
  // Add your function code here!
  kakao.KakaoSdk.init(
    nativeAppKey: '2cb2848330f5d3bd2ad1ff1da266797d',
    javaScriptAppKey: 'aee578049f71b246154f59f5f82c688e',
  );
}
