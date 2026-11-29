import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'survey1_model.dart';
export 'survey1_model.dart';

class Survey1Widget extends StatefulWidget {
  const Survey1Widget({super.key});

  static String routeName = 'survey1';
  static String routePath = '/survey1';

  @override
  State<Survey1Widget> createState() => _Survey1WidgetState();
}

class _Survey1WidgetState extends State<Survey1Widget> {
  late Survey1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Survey1Model());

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
                1,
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
              )
              .eqOrNull(
                'type',
                1,
              ),
        );
        _model.questionsResult = await QuestionsTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'survey_id',
                valueOrDefault<int>(
                  _model.surveyResult?.firstOrNull?.surveyId,
                  0,
                ),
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
                                (valueOrDefault<String>(
                                          functions.getAgeGroupFromBirthdate(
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
                                      ));

  Future<void> _goNext() async {
                                    _model.selected = null;
                                    _model.selectedChoice = null;
                                    _model.selectedChoices = [];
                                    safeSetState(() {});
                                    await _model.pageViewController?.nextPage(
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.ease,
                                    );
                                    _model.selected = () {
                                      if (_model.pointGoesTo.length <
                                          valueOrDefault<int>(
                                            valueOrDefault<int>(
                                                  _model.pageViewCurrentIndex,
                                                  0,
                                                ) +
                                                1,
                                            0,
                                          )) {
                                        return '';
                                      } else if (_model.pointGoesTo
                                              .elementAtOrNull(_model
                                                  .pageViewCurrentIndex) ==
                                          'A') {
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
        title: 'survey1',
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
              iconTheme:
                  IconThemeData(color: FlutterFlowTheme.of(context).tertiary),
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowIconButton(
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
                  Text(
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
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                  ),
                ],
              ),
              actions: [
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 8.0,
                  buttonSize: 60.0,
                  icon: Icon(
                    Icons.menu_rounded,
                    color: Color(0xFF8B94A2),
                    size: 24.0,
                  ),
                  onPressed: () async {
                    scaffoldKey.currentState!.openEndDrawer();
                  },
                ),
              ],
              centerTitle: false,
              elevation: 0.0,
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
                                  Expanded(
                                    child: LinearPercentIndicator(
                                      percent: 0.0,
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
                                  Expanded(
                                    child: LinearPercentIndicator(
                                      percent: 0.0,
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
                                      child: Visibility(
                                        visible: valueOrDefault<int>(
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
                                                      0,
                                                    )
                                                  : valueOrDefault<int>(
                                                      _model.questionsResult
                                                          ?.length,
                                                      0,
                                                    ),
                                              1,
                                            ) !=
                                            0,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              flex: valueOrDefault<int>(
                                                functions.addOne(_model
                                                    .pageViewCurrentIndex),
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
                                                          valueOrDefault<int>(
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
                                                                            1,
                                                                          )
                                                                        : valueOrDefault<
                                                                            int>(
                                                                            _model.questionsResult?.length,
                                                                            1,
                                                                          ),
                                                                    1,
                                                                  ) !=
                                                                  0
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
                                                      functions.addOne(_model
                                                          .pageViewCurrentIndex),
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
                                ].divide(SizedBox(width: 4.0)),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(),
                                child: Builder(
                                  builder: (context) {
                                    final questions = (valueOrDefault<String>(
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
                                                ? _model.questionsResult2
                                                : _model.questionsResult)
                                            ?.toList() ??
                                        [];

                                    return Container(
                                      width: double.infinity,
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 40.0),
                                        child: PageView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          controller:
                                              _model.pageViewController ??=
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
                                                            .fromSTEB(0.0, 40.0,
                                                                0.0, 0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          '1/3단계 · 질문 ${questionsIndex + 1} / ${questions.length}',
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
                                                        Text(
                                                          valueOrDefault<
                                                              String>(
                                                            questionsItem
                                                                .questionText,
                                                            'Missing question text',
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
                                                        FutureBuilder<
                                                            List<ChoicesRow>>(
                                                          future: ChoicesTable()
                                                              .queryRows(
                                                            queryFn: (q) => q
                                                                .eqOrNull(
                                                                  'question_id',
                                                                  questionsItem
                                                                      .questionId,
                                                                )
                                                                .order('letter',
                                                                    ascending:
                                                                        true),
                                                          ),
                                                          builder: (context,
                                                              snapshot) {
                                                            // Customize what your widget looks like when it's loading.
                                                            if (!snapshot
                                                                .hasData) {
                                                              return Center(
                                                                child: SizedBox(
                                                                  width: 50.0,
                                                                  height: 50.0,
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    valueColor:
                                                                        AlwaysStoppedAnimation<
                                                                            Color>(
                                                                      FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            }
                                                            List<ChoicesRow>
                                                                columnChoicesRowList =
                                                                snapshot.data!;

                                                            return Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: List.generate(
                                                                  columnChoicesRowList
                                                                      .length,
                                                                  (columnIndex) {
                                                                final columnChoicesRow =
                                                                    columnChoicesRowList[
                                                                        columnIndex];
                                                                return Padding(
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
                                                                        _model.selectedChoice =
                                                                            columnChoicesRow;
                                                                        _model.addToPointGoesTo(columnIndex ==
                                                                                0
                                                                            ? 'A'
                                                                            : 'B');
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model.selectedChoice =
                                                                            columnChoicesRow;
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            _model.pageViewCurrentIndex,
                                                                            0,
                                                                          ),
                                                                          (_) => columnIndex == 0
                                                                              ? 'A'
                                                                              : 'B',
                                                                        );
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                      await _autoAdvance();
},
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
                                                                      height:
                                                                          50.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                        borderRadius:
                                                                            BorderRadius.circular(4.0),
                                                                        border:
                                                                            Border.all(
                                                                          color: ((columnIndex == 0) &&
                                                                                      (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                            _model.pageViewCurrentIndex,
                                                                                            0,
                                                                                          )) ==
                                                                                          'A')) ||
                                                                                  ((columnIndex == 1) &&
                                                                                      (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                            _model.pageViewCurrentIndex,
                                                                                            0,
                                                                                          )) ==
                                                                                          'B'))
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
                                                                                color: ((columnIndex == 0) &&
                                                                                            (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                  _model.pageViewCurrentIndex,
                                                                                                  0,
                                                                                                )) ==
                                                                                                'A')) ||
                                                                                        ((columnIndex == 1) &&
                                                                                            (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                  _model.pageViewCurrentIndex,
                                                                                                  0,
                                                                                                )) ==
                                                                                                'B'))
                                                                                    ? FlutterFlowTheme.of(context).primary
                                                                                    : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                borderRadius: BorderRadius.circular(4.0),
                                                                                border: Border.all(
                                                                                  color: ((columnIndex == 0) &&
                                                                                              (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                    _model.pageViewCurrentIndex,
                                                                                                    0,
                                                                                                  )) ==
                                                                                                  'A')) ||
                                                                                          ((columnIndex == 1) &&
                                                                                              (_model.pointGoesTo.elementAtOrNull(valueOrDefault<int>(
                                                                                                    _model.pageViewCurrentIndex,
                                                                                                    0,
                                                                                                  )) ==
                                                                                                  'B'))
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
                                                                                        color: _model.selectedChoice?.choiceId == columnChoicesRow.choiceId ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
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
                                                                                    columnChoicesRow.choiceText,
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
                                                      ].divide(SizedBox(
                                                          height: 24.0)),
                                                    ),
                                                  );
                                                } else {
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 40.0,
                                                                0.0, 0.0),
                                                    child:
                                                        SingleChildScrollView(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            '1/3단계 · 질문 ${questionsIndex + 1} / ${questions.length}',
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
                                                                functions.koreanWordBreak(
                                                                    valueOrDefault<
                                                                        String>(
                                                                  questionsItem
                                                                      .questionText,
                                                                  'Missing Question Text',
                                                                )),
                                                                '질문',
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
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        14.0,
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
                                                                            'B');
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            questionsIndex,
                                                                            0,
                                                                          ),
                                                                          (_) =>
                                                                              'B',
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
                                                                            'A');
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        _model
                                                                            .updatePointGoesToAtIndex(
                                                                          valueOrDefault<
                                                                              int>(
                                                                            questionsIndex,
                                                                            0,
                                                                          ),
                                                                          (_) =>
                                                                              'A',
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
                                                                            ? Color(0xFFF5F6F8)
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
                                  _model.selectedChoice = null;
                                  _model.selectedChoices = [];
                                  safeSetState(() {});
                                  await _model.pageViewController?.previousPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.ease,
                                  );
                                  _model.selected = valueOrDefault<String>(
                                    _model.pointGoesTo.elementAtOrNull(
                                                _model.pageViewCurrentIndex) ==
                                            'A'
                                        ? 'yes'
                                        : 'no',
                                    'yes',
                                  );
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
                            if ((functions.addOne(_model.pageViewCurrentIndex) <
                                    (valueOrDefault<String>(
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
                                          ))) &&
                                ((_model.selected != null &&
                                        _model.selected != '') ||
                                    (_model.selectedChoice != null)))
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
                            if (functions.addOne(_model.pageViewCurrentIndex) >=
                                (valueOrDefault<String>(
                                          functions.getAgeGroupFromBirthdate(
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
                                      )))
                              Expanded(
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    FFAppState().updateDashboardPointsStruct(
                                      (e) => e
                                        ..aHan = valueOrDefault<int>(
                                          functions.countPoints(
                                              _model.pointGoesTo.toList(), 'A'),
                                          0,
                                        )
                                        ..bYeol = valueOrDefault<int>(
                                          functions.countPoints(
                                              _model.pointGoesTo.toList(), 'B'),
                                          0,
                                        ),
                                    );
                                    safeSetState(() {});

                                    context.pushNamed(Survey2Widget.routeName);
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
