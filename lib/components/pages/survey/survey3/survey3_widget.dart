import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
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
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'survey3_model.dart';
export 'survey3_model.dart';

class Survey3Widget extends StatefulWidget {
  const Survey3Widget({super.key});

  static String routeName = 'survey3';
  static String routePath = '/survey3';

  @override
  State<Survey3Widget> createState() => _Survey3WidgetState();
}

class _Survey3WidgetState extends State<Survey3Widget> {
  late Survey3Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Survey3Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (valueOrDefault<String>(
            functions.getAgeGroupFromBirthdate(valueOrDefault<int>(
              FFAppState().CurrentUser.birthdate?.millisecondsSinceEpoch,
              0,
            )),
            '0',
          ) ==
          '<11') {
        _model.surveyResult2 = await SurveysTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'ageGroup',
                '<11',
              )
              .eqOrNull(
                'type',
                3,
              )
              .eqOrNull(
                'a_or_b',
                FFAppState().dashboardPoints.aHan >
                        valueOrDefault<int>(
                          FFAppState().dashboardPoints.bYeol,
                          0,
                        )
                    ? 'A'
                    : 'B',
              )
              .eqOrNull(
                'c_or_d',
                FFAppState().dashboardPoints.cJo >
                        valueOrDefault<int>(
                          FFAppState().dashboardPoints.dSeub,
                          0,
                        )
                    ? 'C'
                    : 'D',
              ),
        );
        _model.questionsResult2 = await QuestionsTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'survey_id',
                valueOrDefault<int>(
                  _model.surveyResult2?.firstOrNull?.surveyId,
                  0,
                ),
              )
              .eqOrNull(
                'is_hidden',
                false,
              )
              .order('order', ascending: true),
        );
      } else {
        _model.surveyResult = await SurveysTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'type',
                3,
              )
              .eqOrNull(
                'a_or_b',
                FFAppState().dashboardPoints.aHan >
                        valueOrDefault<int>(
                          FFAppState().dashboardPoints.bYeol,
                          0,
                        )
                    ? 'A'
                    : 'B',
              )
              .eqOrNull(
                'c_or_d',
                FFAppState().dashboardPoints.cJo >
                        valueOrDefault<int>(
                          FFAppState().dashboardPoints.dSeub,
                          0,
                        )
                    ? 'C'
                    : 'D',
              )
              .eqOrNull(
                'gender',
                functions.toLowecase(FFAppState().CurrentUser.gender),
              )
              .eqOrNull(
                'ageGroup',
                valueOrDefault<String>(
                  functions.getAgeGroupFromBirthdate(valueOrDefault<int>(
                    FFAppState().CurrentUser.birthdate?.millisecondsSinceEpoch,
                    0,
                  )),
                  '0',
                ),
              ),
        );
        _model.questionsResult = await QuestionsTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'survey_id',
                _model.surveyResult?.firstOrNull?.surveyId,
              )
              .eqOrNull(
                'is_hidden',
                false,
              )
              .order('order', ascending: true),
        );
      }

      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  bool get _isLastQuestion => functions.addOne(_model.pageViewCurrentIndex) >=
                                      valueOrDefault<int>(
                                        valueOrDefault<String>(
                                                  functions
                                                      .getAgeGroupFromBirthdate(
                                                          valueOrDefault<int>(
                                                    FFAppState()
                                                        .CurrentUser
                                                        .birthdate
                                                        ?.millisecondsSinceEpoch,
                                                    0,
                                                  )),
                                                  '0',
                                                ) ==
                                                '<11'
                                            ? valueOrDefault<int>(
                                                _model.questionsResult2?.length,
                                                0,
                                              )
                                            : valueOrDefault<int>(
                                                _model.questionsResult?.length,
                                                0,
                                              ),
                                        0,
                                      );

  Future<void> _goNext() async {
                                    _model.selected = null;
                                    _model.selectedChoices = [];
                                    safeSetState(() {});
                                    await _model.pageViewController?.nextPage(
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.ease,
                                    );
                                    _model.selected = () {
                                      if (_model.pointGoesTo.length <
                                          valueOrDefault<int>(
                                            _model.pageViewCurrentIndex + 1,
                                            0,
                                          )) {
                                        return '';
                                      } else if (_model.pointGoesTo
                                              .elementAtOrNull(_model
                                                  .pageViewCurrentIndex) ==
                                          'E') {
                                        return 'yes';
                                      } else {
                                        return 'no';
                                      }
                                    }();
                                    safeSetState(() {});
                                  }

  // Auto-advance after an answer is picked (not on the last question).
  Future<void> _autoAdvance() async {
    if (_isLastQuestion) return;
    await Future.delayed(const Duration(milliseconds: 280));
    if (!mounted) return;
    await _goNext();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'survey3',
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
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                buttonSize: 60.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              title: Text(
                '체질 설문',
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
                  width: double.infinity,
                  height: double.infinity,
                  constraints: BoxConstraints(
                    maxWidth: 600.0,
                  ),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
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
                                      percent: valueOrDefault<double>(
                                        valueOrDefault<int>(
                                              _model.pageViewCurrentIndex,
                                              0,
                                            ) /
                                            valueOrDefault<int>(
                                              valueOrDefault<String>(
                                                        functions
                                                            .getAgeGroupFromBirthdate(
                                                                valueOrDefault<
                                                                    int>(
                                                          FFAppState()
                                                              .CurrentUser
                                                              .birthdate
                                                              ?.millisecondsSinceEpoch,
                                                          0,
                                                        )),
                                                        '0',
                                                      ) ==
                                                      '<11'
                                                  ? valueOrDefault<int>(
                                                      _model.questionsResult2
                                                          ?.length,
                                                      1,
                                                    )
                                                  : valueOrDefault<int>(
                                                      _model.questionsResult
                                                          ?.length,
                                                      1,
                                                    ),
                                              1,
                                            ),
                                        0.0,
                                      ),
                                      lineHeight: 5.0,
                                      animation: true,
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
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 3.0, 0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(),
                                      child: Visibility(
                                        visible: valueOrDefault<String>(
                                              (valueOrDefault<String>(
                                                            functions
                                                                .getAgeGroupFromBirthdate(
                                                                    valueOrDefault<
                                                                        int>(
                                                              FFAppState()
                                                                  .CurrentUser
                                                                  .birthdate
                                                                  ?.millisecondsSinceEpoch,
                                                              0,
                                                            )),
                                                            '0',
                                                          ) ==
                                                          '<11'
                                                      ? valueOrDefault<int>(
                                                          _model
                                                              .questionsResult2
                                                              ?.length,
                                                          0,
                                                        )
                                                      : valueOrDefault<int>(
                                                          _model.questionsResult
                                                              ?.length,
                                                          0,
                                                        ))
                                                  .toString(),
                                              '1',
                                            ) !=
                                            '0',
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              flex: valueOrDefault<int>(
                                                functions
                                                    .addOne(valueOrDefault<int>(
                                                  _model.pageViewCurrentIndex,
                                                  0,
                                                )),
                                                1,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(),
                                              ),
                                            ),
                                            Container(
                                              decoration: BoxDecoration(),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  formatNumber(
                                                    valueOrDefault<int>(
                                                          _model
                                                              .pageViewCurrentIndex,
                                                          0,
                                                        ) /
                                                        valueOrDefault<int>(
                                                          valueOrDefault<
                                                                      String>(
                                                                    functions.getAgeGroupFromBirthdate(
                                                                        valueOrDefault<
                                                                            int>(
                                                                      FFAppState()
                                                                          .CurrentUser
                                                                          .birthdate
                                                                          ?.millisecondsSinceEpoch,
                                                                      0,
                                                                    )),
                                                                    '0',
                                                                  ) ==
                                                                  '<11'
                                                              ? valueOrDefault<
                                                                  int>(
                                                                  _model
                                                                      .questionsResult2
                                                                      ?.length,
                                                                  1,
                                                                )
                                                              : valueOrDefault<
                                                                  int>(
                                                                  _model
                                                                      .questionsResult
                                                                      ?.length,
                                                                  1,
                                                                ),
                                                          1,
                                                        ),
                                                    formatType:
                                                        FormatType.percent,
                                                  ),
                                                  '0%',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF14181F),
                                                          fontSize: 10.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: valueOrDefault<int>(
                                                (valueOrDefault<int>(
                                                          valueOrDefault<
                                                                      String>(
                                                                    (valueOrDefault<String>(
                                                                                  functions.getAgeGroupFromBirthdate(valueOrDefault<int>(
                                                                                    FFAppState().CurrentUser.birthdate?.millisecondsSinceEpoch,
                                                                                    0,
                                                                                  )),
                                                                                  '0',
                                                                                ) ==
                                                                                '<11'
                                                                            ? valueOrDefault<int>(
                                                                                _model.questionsResult2?.length,
                                                                                0,
                                                                              )
                                                                            : valueOrDefault<int>(
                                                                                _model.questionsResult?.length,
                                                                                0,
                                                                              ))
                                                                        .toString(),
                                                                    '1',
                                                                  ) !=
                                                                  '0'
                                                              ? valueOrDefault<
                                                                  int>(
                                                                  valueOrDefault<
                                                                              String>(
                                                                            functions.getAgeGroupFromBirthdate(valueOrDefault<int>(
                                                                              FFAppState().CurrentUser.birthdate?.millisecondsSinceEpoch,
                                                                              0,
                                                                            )),
                                                                            '0',
                                                                          ) ==
                                                                          '<11'
                                                                      ? valueOrDefault<
                                                                          int>(
                                                                          _model
                                                                              .questionsResult2
                                                                              ?.length,
                                                                          1,
                                                                        )
                                                                      : valueOrDefault<
                                                                          int>(
                                                                          _model
                                                                              .questionsResult
                                                                              ?.length,
                                                                          1,
                                                                        ),
                                                                  1,
                                                                )
                                                              : 1,
                                                          1,
                                                        ) +
                                                        1) -
                                                    valueOrDefault<int>(
                                                      functions.addOne(
                                                          valueOrDefault<int>(
                                                        _model
                                                            .pageViewCurrentIndex,
                                                        0,
                                                      )),
                                                      1,
                                                    ),
                                                1,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 4.0)),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(),
                                child: Visibility(
                                  visible: (_model.questionsResult2 != null &&
                                          (_model.questionsResult2)!
                                              .isNotEmpty) ||
                                      (_model.questionsResult != null &&
                                          (_model.questionsResult)!.isNotEmpty),
                                  child: Builder(
                                    builder: (context) {
                                      final questions = (valueOrDefault<String>(
                                                    functions
                                                        .getAgeGroupFromBirthdate(
                                                            valueOrDefault<int>(
                                                      FFAppState()
                                                          .CurrentUser
                                                          .birthdate
                                                          ?.millisecondsSinceEpoch,
                                                      0,
                                                    )),
                                                    '0',
                                                  ) ==
                                                  '<11'
                                              ? _model.questionsResult2!
                                              : _model.questionsResult!)
                                          .toList();

                                      return Container(
                                        width: double.infinity,
                                        height: 500.0,
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 40.0),
                                          child: PageView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            controller: _model
                                                    .pageViewController ??=
                                                PageController(
                                                    initialPage: max(
                                                        0,
                                                        min(
                                                            0,
                                                            questions.length -
                                                                1))),
                                            onPageChanged: (_) =>
                                                safeSetState(() {}),
                                            scrollDirection: Axis.horizontal,
                                            itemCount: questions.length,
                                            itemBuilder:
                                                (context, questionsIndex) {
                                              final questionsItem =
                                                  questions[questionsIndex];
                                              return Builder(
                                                builder: (context) {
                                                  if (questionsItem.type ==
                                                      ("multipleChoice")) {
                                                    return Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  40.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            '3/3단계 · 질문 ${questionsIndex + 1} / ${questions.length}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .notoSansKr(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions.koreanWordBreak(
                                                                    valueOrDefault<
                                                                        String>(
                                                                  questionsItem
                                                                      .questionText,
                                                                  'Missing question text',
                                                                )),
                                                                '[Question Text]',
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .notoSansKr(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                FutureBuilder<
                                                                    List<
                                                                        ChoicesRow>>(
                                                                  future: ChoicesTable()
                                                                      .queryRows(
                                                                    queryFn: (q) => q
                                                                        .eqOrNull(
                                                                          'question_id',
                                                                          questionsItem
                                                                              .questionId,
                                                                        )
                                                                        .order('letter', ascending: true),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<ChoicesRow>
                                                                        columnChoicesRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    return Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: List.generate(
                                                                          columnChoicesRowList
                                                                              .length,
                                                                          (columnIndex) {
                                                                        final columnChoicesRow =
                                                                            columnChoicesRowList[columnIndex];
                                                                        return Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              24.0,
                                                                              0.0,
                                                                              24.0,
                                                                              0.0),
                                                                          child:
                                                                              InkWell(
                                                                            splashColor:
                                                                                Colors.transparent,
                                                                            focusColor:
                                                                                Colors.transparent,
                                                                            hoverColor:
                                                                                Colors.transparent,
                                                                            highlightColor:
                                                                                Colors.transparent,
                                                                            onTap:
                                                                                () async {
                                                                              if (_model.pageViewCurrentIndex >=
                                                                                  valueOrDefault<int>(
                                                                                    _model.pointGoesTo.length,
                                                                                    0,
                                                                                  )) {
                                                                                _model.addToPointGoesTo(columnIndex == 0 ? 'E' : 'F');
                                                                                _model.selected = columnIndex == 0 ? 'E' : 'F';
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                _model.updatePointGoesToAtIndex(
                                                                                  valueOrDefault<int>(
                                                                                    _model.pageViewCurrentIndex,
                                                                                    0,
                                                                                  ),
                                                                                  (_) => columnIndex == 0 ? 'E' : 'F',
                                                                                );
                                                                                _model.selected = columnIndex == 0 ? 'E' : 'F';
                                                                                safeSetState(() {});
                                                                              }

                                                                              safeSetState(() {});
                                                                              await _autoAdvance();
},
                                                                            child:
                                                                                Container(
                                                                              width: double.infinity,
                                                                              decoration: BoxDecoration(
                                                                                color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                borderRadius: BorderRadius.circular(4.0),
                                                                                border: Border.all(
                                                                                  color: ((columnIndex == 0) &&
                                                                                              (_model.pageViewCurrentIndex <
                                                                                                  valueOrDefault<int>(
                                                                                                    _model.pointGoesTo.length,
                                                                                                    0,
                                                                                                  )) &&
                                                                                              (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                    _model.pageViewCurrentIndex,
                                                                                                    0,
                                                                                                  )) ==
                                                                                                  'E')) ||
                                                                                          ((columnIndex == 1) &&
                                                                                              (_model.pageViewCurrentIndex <
                                                                                                  valueOrDefault<int>(
                                                                                                    _model.pointGoesTo.length,
                                                                                                    0,
                                                                                                  )) &&
                                                                                              (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                    _model.pageViewCurrentIndex,
                                                                                                    0,
                                                                                                  )) ==
                                                                                                  'F'))
                                                                                      ? FlutterFlowTheme.of(context).primary
                                                                                      : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  children: [
                                                                                    Container(
                                                                                      width: 25.0,
                                                                                      height: 25.0,
                                                                                      decoration: BoxDecoration(
                                                                                        color: ((columnIndex == 0) &&
                                                                                                    (_model.pageViewCurrentIndex <
                                                                                                        valueOrDefault<int>(
                                                                                                          _model.pointGoesTo.length,
                                                                                                          0,
                                                                                                        )) &&
                                                                                                    (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                          _model.pageViewCurrentIndex,
                                                                                                          0,
                                                                                                        )) ==
                                                                                                        'E')) ||
                                                                                                ((columnIndex == 1) &&
                                                                                                    (_model.pageViewCurrentIndex <
                                                                                                        valueOrDefault<int>(
                                                                                                          _model.pointGoesTo.length,
                                                                                                          0,
                                                                                                        )) &&
                                                                                                    (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                          _model.pageViewCurrentIndex,
                                                                                                          0,
                                                                                                        )) ==
                                                                                                        'F'))
                                                                                            ? FlutterFlowTheme.of(context).primary
                                                                                            : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        borderRadius: BorderRadius.circular(4.0),
                                                                                        border: Border.all(
                                                                                          color: ((columnIndex == 0) &&
                                                                                                      (_model.pageViewCurrentIndex <
                                                                                                          valueOrDefault<int>(
                                                                                                            _model.pointGoesTo.length,
                                                                                                            0,
                                                                                                          )) &&
                                                                                                      (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                            _model.pageViewCurrentIndex,
                                                                                                            0,
                                                                                                          )) ==
                                                                                                          'E')) ||
                                                                                                  ((columnIndex == 1) &&
                                                                                                      (_model.pageViewCurrentIndex <
                                                                                                          valueOrDefault<int>(
                                                                                                            _model.pointGoesTo.length,
                                                                                                            0,
                                                                                                          )) &&
                                                                                                      (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                            _model.pageViewCurrentIndex,
                                                                                                            0,
                                                                                                          )) ==
                                                                                                          'F'))
                                                                                              ? FlutterFlowTheme.of(context).primary
                                                                                              : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                      ),
                                                                                      child: Align(
                                                                                        alignment: AlignmentDirectional(0.0, 0.0),
                                                                                        child: Text(
                                                                                          functions.createAlphabetsForMultipleChoice(columnIndex),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.notoSansKr(
                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                color: ((columnIndex == 0) &&
                                                                                                            (_model.pageViewCurrentIndex <
                                                                                                                valueOrDefault<int>(
                                                                                                                  _model.pointGoesTo.length,
                                                                                                                  0,
                                                                                                                )) &&
                                                                                                            (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                                  _model.pageViewCurrentIndex,
                                                                                                                  0,
                                                                                                                )) ==
                                                                                                                'E')) ||
                                                                                                        ((columnIndex == 1) &&
                                                                                                            (_model.pageViewCurrentIndex <
                                                                                                                valueOrDefault<int>(
                                                                                                                  _model.pointGoesTo.length,
                                                                                                                  0,
                                                                                                                )) &&
                                                                                                            (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                                  _model.pageViewCurrentIndex,
                                                                                                                  0,
                                                                                                                )) ==
                                                                                                                'F'))
                                                                                                    ? FlutterFlowTheme.of(context).secondaryBackground
                                                                                                    : FlutterFlowTheme.of(context).primaryText,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Expanded(
                                                                                      child: Flex(
                                                                                        direction: Axis.vertical,
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                                        children: [
                                                                                          Text(
                                                                                            functions.koreanWordBreak(columnChoicesRow.choiceText),
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  font: GoogleFonts.notoSansKr(
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  ].divide(SizedBox(width: 12.0)),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }).divide(SizedBox(
                                                                          height:
                                                                              12.0)),
                                                                    );
                                                                  },
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          24.0,
                                                                          0.0,
                                                                          24.0,
                                                                          0.0),
                                                                  child:
                                                                      InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      if (_model
                                                                              .pageViewCurrentIndex >=
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pointGoesTo.length,
                                                                            0,
                                                                          )) {
                                                                        _model.addToPointGoesTo(
                                                                            '');
                                                                        _model.selected =
                                                                            'None';
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pageViewCurrentIndex,
                                                                            0,
                                                                          ),
                                                                          (_) =>
                                                                              '',
                                                                        );
                                                                        _model.selected =
                                                                            'None';
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                      await _autoAdvance();
},
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                        borderRadius:
                                                                            BorderRadius.circular(4.0),
                                                                        border:
                                                                            Border.all(
                                                                          color: (_model.pageViewCurrentIndex <
                                                                                      valueOrDefault<int>(
                                                                                        _model.pointGoesTo.length,
                                                                                        0,
                                                                                      )) &&
                                                                                  (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                        _model.pageViewCurrentIndex,
                                                                                        0,
                                                                                      )) ==
                                                                                      '')
                                                                              ? FlutterFlowTheme.of(context).primary
                                                                              : FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            12.0,
                                                                            12.0,
                                                                            12.0,
                                                                            12.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children:
                                                                              [
                                                                            Container(
                                                                              width: 25.0,
                                                                              height: 25.0,
                                                                              decoration: BoxDecoration(
                                                                                color: (_model.pageViewCurrentIndex <
                                                                                            valueOrDefault<int>(
                                                                                              _model.pointGoesTo.length,
                                                                                              0,
                                                                                            )) &&
                                                                                        (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                              _model.pageViewCurrentIndex,
                                                                                              0,
                                                                                            )) ==
                                                                                            '')
                                                                                    ? FlutterFlowTheme.of(context).primary
                                                                                    : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                borderRadius: BorderRadius.circular(4.0),
                                                                                border: Border.all(
                                                                                  color: (_model.pageViewCurrentIndex <
                                                                                              valueOrDefault<int>(
                                                                                                _model.pointGoesTo.length,
                                                                                                0,
                                                                                              )) &&
                                                                                          (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                _model.pageViewCurrentIndex,
                                                                                                0,
                                                                                              )) ==
                                                                                              '')
                                                                                      ? FlutterFlowTheme.of(context).primary
                                                                                      : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ),
                                                                              child: Align(
                                                                                alignment: AlignmentDirectional(0.0, 0.0),
                                                                                child: Text(
                                                                                  'C',
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.notoSansKr(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: (_model.pageViewCurrentIndex <
                                                                                                    valueOrDefault<int>(
                                                                                                      _model.pointGoesTo.length,
                                                                                                      0,
                                                                                                    )) &&
                                                                                                (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                      _model.pageViewCurrentIndex,
                                                                                                      0,
                                                                                                    )) ==
                                                                                                    '')
                                                                                            ? FlutterFlowTheme.of(context).secondaryBackground
                                                                                            : FlutterFlowTheme.of(context).primaryText,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Flex(
                                                                                direction: Axis.vertical,
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    '해당사항 없음',
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.notoSansKr(
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ].divide(SizedBox(width: 12.0)),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  height:
                                                                      12.0)),
                                                            ),
                                                          ),
                                                          if (valueOrDefault<
                                                              bool>(
                                                            (functions.addOne(_model
                                                                        .pageViewCurrentIndex) >=
                                                                    valueOrDefault<
                                                                        int>(
                                                                      valueOrDefault<
                                                                                  String>(
                                                                                functions.getAgeGroupFromBirthdate(valueOrDefault<int>(
                                                                                  FFAppState().CurrentUser.birthdate?.millisecondsSinceEpoch,
                                                                                  0,
                                                                                )),
                                                                                '0',
                                                                              ) ==
                                                                              '<11'
                                                                          ? valueOrDefault<
                                                                              int>(
                                                                              _model.questionsResult2?.length,
                                                                              0,
                                                                            )
                                                                          : valueOrDefault<
                                                                              int>(
                                                                              _model.questionsResult?.length,
                                                                              0,
                                                                            ),
                                                                      0,
                                                                    )) &&
                                                                (functions.countPoints(
                                                                        _model
                                                                            .pointGoesTo
                                                                            .toList(),
                                                                        'E') ==
                                                                    0) &&
                                                                (functions.countPoints(
                                                                        _model
                                                                            .pointGoesTo
                                                                            .toList(),
                                                                        'F') ==
                                                                    0),
                                                            false,
                                                          ))
                                                            Text(
                                                              '적어도 한 번은 A 또는 B를 선택하세요.',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .notoSansKr(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                        ].divide(SizedBox(
                                                            height: 24.0)),
                                                      ),
                                                    );
                                                  } else {
                                                    return Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  40.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            '3/3단계 · 질문 ${questionsIndex + 1} / ${questions.length}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .notoSansKr(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        50.0,
                                                                        0.0,
                                                                        50.0,
                                                                        0.0),
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                questionsItem
                                                                    .questionText,
                                                                'Missing Question Text',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .notoSansKr(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        24.0,
                                                                        24.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      if (_model
                                                                              .pageViewCurrentIndex >=
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pointGoesTo.length,
                                                                            0,
                                                                          )) {
                                                                        _model.selected =
                                                                            'no';
                                                                        _model.addToPointGoesTo(
                                                                            'F');
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pageViewCurrentIndex,
                                                                            0,
                                                                          ),
                                                                          (_) =>
                                                                              'F',
                                                                        );
                                                                        _model.selected =
                                                                            'no';
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                      await _autoAdvance();
},
                                                                    child:
                                                                        Container(
                                                                      width:
                                                                          170.0,
                                                                      height:
                                                                          170.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: _model.selected ==
                                                                                'no'
                                                                            ? Color(0xFFFFF1F1)
                                                                            : Color(0x34303D4C),
                                                                        borderRadius:
                                                                            BorderRadius.circular(24.0),
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceEvenly,
                                                                        children: [
                                                                          Icon(
                                                                            Icons.close_rounded,
                                                                            color: _model.selected == 'no'
                                                                                ? FlutterFlowTheme.of(context).error
                                                                                : Color(0xA7303D4C),
                                                                            size:
                                                                                72.0,
                                                                          ),
                                                                          Text(
                                                                            '아니에요',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.notoSansKr(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Colors.black,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child:
                                                                      InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      if (_model
                                                                              .pageViewCurrentIndex >=
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pointGoesTo.length,
                                                                            0,
                                                                          )) {
                                                                        _model.selected =
                                                                            'yes';
                                                                        _model.addToPointGoesTo(
                                                                            'E');
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pageViewCurrentIndex,
                                                                            0,
                                                                          ),
                                                                          (_) =>
                                                                              'E',
                                                                        );
                                                                        _model.selected =
                                                                            'yes';
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                      await _autoAdvance();
},
                                                                    child:
                                                                        Container(
                                                                      width:
                                                                          170.0,
                                                                      height:
                                                                          170.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: _model.selected ==
                                                                                'yes'
                                                                            ? Color(0x33008CFF)
                                                                            : Color(0x32303D4C),
                                                                        borderRadius:
                                                                            BorderRadius.circular(24.0),
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceEvenly,
                                                                        children: [
                                                                          Icon(
                                                                            Icons.circle_outlined,
                                                                            color: _model.selected == 'yes'
                                                                                ? FlutterFlowTheme.of(context).primary
                                                                                : Color(0xA7303D4C),
                                                                            size:
                                                                                68.0,
                                                                          ),
                                                                          Text(
                                                                            '맞아요',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.notoSansKr(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Colors.black,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 16.0)),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 24.0)),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 60.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  _model.selected = null;
                                  _model.selectedChoices = [];
                                  safeSetState(() {});
                                  await _model.pageViewController?.previousPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.ease,
                                  );
                                  _model.selected = _model.pointGoesTo
                                              .elementAtOrNull(_model
                                                  .pageViewCurrentIndex) ==
                                          'E'
                                      ? 'yes'
                                      : 'no';
                                  safeSetState(() {});
                                },
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 0.5,
                                  height: 100.0,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F6F8),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Text(
                                      '이전 질문',
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: GoogleFonts.notoSansKr(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF14181F),
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (valueOrDefault<bool>(
                                  functions
                                          .addOne(_model.pageViewCurrentIndex) <
                                      valueOrDefault<int>(
                                        valueOrDefault<String>(
                                                  functions
                                                      .getAgeGroupFromBirthdate(
                                                          valueOrDefault<int>(
                                                    FFAppState()
                                                        .CurrentUser
                                                        .birthdate
                                                        ?.millisecondsSinceEpoch,
                                                    0,
                                                  )),
                                                  '0',
                                                ) ==
                                                '<11'
                                            ? valueOrDefault<int>(
                                                _model.questionsResult2?.length,
                                                0,
                                              )
                                            : valueOrDefault<int>(
                                                _model.questionsResult?.length,
                                                0,
                                              ),
                                        0,
                                      ),
                                  false,
                                ) &&
                                ((_model.selected != null &&
                                        _model.selected != '') ||
                                    (_model.selected != null &&
                                        _model.selected != '')))
                              Expanded(
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
 await _goNext();
 },
                                  child: Container(
                                    height: 100.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                    child: Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        '다음 질문',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.notoSansKr(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            if (valueOrDefault<bool>(
                              (functions.addOne(_model.pageViewCurrentIndex) >=
                                      valueOrDefault<int>(
                                        valueOrDefault<String>(
                                                  functions
                                                      .getAgeGroupFromBirthdate(
                                                          valueOrDefault<int>(
                                                    FFAppState()
                                                        .CurrentUser
                                                        .birthdate
                                                        ?.millisecondsSinceEpoch,
                                                    0,
                                                  )),
                                                  '0',
                                                ) ==
                                                '<11'
                                            ? valueOrDefault<int>(
                                                _model.questionsResult2?.length,
                                                0,
                                              )
                                            : valueOrDefault<int>(
                                                _model.questionsResult?.length,
                                                0,
                                              ),
                                        0,
                                      )) &&
                                  !valueOrDefault<bool>(
                                    (functions.countPoints(
                                                _model.pointGoesTo.toList(),
                                                'E') ==
                                            0) &&
                                        (functions.countPoints(
                                                _model.pointGoesTo.toList(),
                                                'F') ==
                                            0),
                                    false,
                                  ),
                              false,
                            ))
                              Expanded(
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await actions.setPersonalityFromPoints(
                                      _model.pointGoesTo.toList(),
                                    );

                                    context.pushNamed(
                                        SurveyLoadingResultsWidget.routeName);

                                    _model.apiResult9bv =
                                        await SendKakaoNotificationCall.call(
                                      subject1:
                                          KakaoNotification.onComplete.name,
                                      receiver1: FFAppState().CurrentUser.phone,
                                      recvname1: FFAppState().CurrentUser.name,
                                    );

                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    height: 100.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                    child: Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        '완료',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.notoSansKr(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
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
