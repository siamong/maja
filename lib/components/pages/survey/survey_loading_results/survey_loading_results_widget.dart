import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'survey_loading_results_model.dart';
export 'survey_loading_results_model.dart';

class SurveyLoadingResultsWidget extends StatefulWidget {
  const SurveyLoadingResultsWidget({super.key});

  static String routeName = 'surveyLoadingResults';
  static String routePath = '/surveyLoadingResults';

  @override
  State<SurveyLoadingResultsWidget> createState() =>
      _SurveyLoadingResultsWidgetState();
}

class _SurveyLoadingResultsWidgetState
    extends State<SurveyLoadingResultsWidget> {
  late SurveyLoadingResultsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SurveyLoadingResultsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.resultingValue = await ResponsesTable().insert({
        'a_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.aHan,
          0,
        ),
        'b_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.bYeol,
          0,
        ),
        'c_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.cJo,
          0,
        ),
        'd_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.dSeub,
          0,
        ),
        'e_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.ePoints,
          0,
        ),
        'f_points': valueOrDefault<int>(
          FFAppState().dashboardPoints.fPoints,
          0,
        ),
        'user': valueOrDefault<String>(
          currentUserUid,
          '70672eaf-73a1-41e7-a5ae-a722807c083e',
        ),
        'personality_id': FFAppState().specificPersonalityId,
      });
      await Future.delayed(
        Duration(
          milliseconds: 1000,
        ),
      );

      context.pushNamed(
        ReportWidget.routeName,
        queryParameters: {
          'previousResponse': serializeParam(
            _model.resultingValue,
            ParamType.SupabaseRow,
          ),
        }.withoutNulls,
      );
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
        title: 'surveyLoadingResults',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            endDrawer: Drawer(
              elevation: 16.0,
              child: wrapWithModel(
                model: _model.sideNavigationModel,
                updateCallback: () => safeSetState(() {}),
                child: SideNavigationWidget(),
              ),
            ),
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              automaticallyImplyLeading: false,
              title: Text(
                '검사 중...',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.notoSansKr(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: 600.0,
                  ),
                  decoration: BoxDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 3.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: LinearPercentIndicator(
                                    percent: 1.0,
                                    lineHeight: 5.0,
                                    animation: false,
                                    animateFromLastPercent: true,
                                    progressColor:
                                        FlutterFlowTheme.of(context).primary,
                                    backgroundColor: Color(0xCCE4E4E4),
                                    barRadius: Radius.circular(20.0),
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                                Expanded(
                                  child: LinearPercentIndicator(
                                    percent: 1.0,
                                    lineHeight: 5.0,
                                    animation: false,
                                    animateFromLastPercent: true,
                                    progressColor:
                                        FlutterFlowTheme.of(context).primary,
                                    backgroundColor: Color(0xCCE4E4E4),
                                    barRadius: Radius.circular(20.0),
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                                Expanded(
                                  child: LinearPercentIndicator(
                                    percent: 1.0,
                                    lineHeight: 5.0,
                                    animation: false,
                                    animateFromLastPercent: true,
                                    progressColor:
                                        FlutterFlowTheme.of(context).primary,
                                    backgroundColor: Color(0xCCE4E4E4),
                                    barRadius: Radius.circular(20.0),
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 100.0,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '잠시만 기다려주세요...',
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
                                      color: Color(0xFFACB7C3),
                                      fontSize: 24.0,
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
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
