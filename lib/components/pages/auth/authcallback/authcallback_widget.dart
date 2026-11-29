import '/auth/custom_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'authcallback_model.dart';
export 'authcallback_model.dart';

class AuthcallbackWidget extends StatefulWidget {
  const AuthcallbackWidget({
    super.key,
    required this.accessToken,
  });

  final String? accessToken;

  static String routeName = 'authcallback';
  static String routePath = '/auth-callback';

  @override
  State<AuthcallbackWidget> createState() => _AuthcallbackWidgetState();
}

class _AuthcallbackWidgetState extends State<AuthcallbackWidget> {
  late AuthcallbackModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthcallbackModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 3000,
        ),
      );
      _model.result = await actions.handleAuthCallback();
      // No login session in the URL (plain visit): don't sign in with
      // empty values -- that stored a fake "null" user.
      if (_model.result == null) {
        return;
      }
      GoRouter.of(context).prepareAuthEvent();
      await authManager.signIn(
        authenticationToken: getJsonField(
          _model.result,
          r'''$.accessToken''',
        ).toString(),
        refreshToken: getJsonField(
          _model.result,
          r'''$.refreshToken''',
        ).toString(),
        tokenExpiration: functions.convertIntToDate(getJsonField(
          _model.result,
          r'''$.expiresAt''',
        )),
        authUid: getJsonField(
          _model.result,
          r'''$.userId''',
        ).toString(),
      );
      _model.currentUser1 = await UsersTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'id',
          currentUserUid,
        ),
      );
      if (!(_model.currentUser1 != null && (_model.currentUser1)!.isNotEmpty)) {
        await UsersTable().insert({
          'id': getJsonField(
            _model.result,
            r'''$.userId''',
          ).toString(),
        });

        context.goNamedAuth(SurveyFormWidget.routeName, context.mounted);
      } else {
        FFAppState().CurrentUser = CurrentUserStruct(
          name: _model.currentUser1?.firstOrNull?.name,
          heightCm: _model.currentUser1?.firstOrNull?.heightcm,
          weightKg: _model.currentUser1?.firstOrNull?.weightkg,
          birthdate: _model.currentUser1?.firstOrNull?.birthdate,
          gender: _model.currentUser1?.firstOrNull?.gender,
          phone: _model.currentUser1?.firstOrNull?.phone,
          email: _model.currentUser1?.firstOrNull?.email,
          city: _model.currentUser1?.firstOrNull?.city,
          region: _model.currentUser1?.firstOrNull?.region,
        );
        FFAppState().update(() {});
        if (FFAppState().CurrentUser.name == null ||
            FFAppState().CurrentUser.name == '') {
          context.goNamedAuth(SurveyFormWidget.routeName, context.mounted);
        } else {
          context.goNamedAuth(
            HomeWidget.routeName,
            context.mounted,
            queryParameters: {
              'isFromKakaoLogout': serializeParam(
                false,
                ParamType.bool,
              ),
            }.withoutNulls,
          );
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'authcallback',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(
                            '로그인 중....',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  font: GoogleFonts.notoSansKr(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
