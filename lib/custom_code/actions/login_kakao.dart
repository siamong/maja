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

import 'package:flutter/services.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart' as kakao;

Future loginKakao() async {
  // 1. 카카오톡 사용 혹은 계정을 이용하여 카카오 로그인
  final supabase = SupaFlow.client;

  // if (await kakao.isKakaoTalkInstalled()) {
  //   await kakao.UserApi.instance.loginWithKakaoTalk();
  // } else {
  //   await kakao.UserApi.instance.loginWithKakaoAccount();
  // }

  // // 2. 카카오 유저 정보로부터 앱에서 사용할 유저 데이터 가공
  // final kakaoUser = await kakao.UserApi.instance.me();
  // // print('### kakaoUser: $kakaoUser');
  // final user = {
  //   'email': kakaoUser.kakaoAccount?.email,
  //   'displayName': kakaoUser.properties?['nickname'],
  //   'photoURL': kakaoUser.kakaoAccount?.profile?.profileImageUrl,
  //   'uid': 'kakao_${kakaoUser.id}',
  //   'phoneNumber': kakaoUser.kakaoAccount?.phoneNumber,
  // };
  // //print('### user before remove null: $user');
  // // null 데이터 제거
  // user.removeWhere((key, value) => value == null);
  // //print('### user: $user');

  // 3. cloud functions 를 이용하여 커스텀 토큰 생성
  final isSignedIn = await supabase.auth.signInWithOAuth(
    // Provider.kakao,
    OAuthProvider.kakao,
  );

  return null;
}
