import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/pages/personality_report_tabs/basic_report_tab/basic_report_tab_widget.dart';
import '/components/pages/personality_report_tabs/premium_report_tab/premium_report_tab_widget.dart';
import '/components/pages/personality_report_tabs/require_referral_component/require_referral_component_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'report_model.dart';
export 'report_model.dart';

class ReportWidget extends StatefulWidget {
  const ReportWidget({
    super.key,
    this.specificPersonalityId,
    this.previousResponse,
    bool? noSurveysTaken,
  }) : this.noSurveysTaken = noSurveysTaken ?? false;

  final int? specificPersonalityId;
  final ResponsesRow? previousResponse;
  final bool noSurveysTaken;

  static String routeName = 'report';
  static String routePath = '/report';

  @override
  State<ReportWidget> createState() => _ReportWidgetState();
}

class _ReportWidgetState extends State<ReportWidget>
    with TickerProviderStateMixin {
  late ReportModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReportModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget!.specificPersonalityId != null) {
        FFAppState().specificPersonalityId = widget!.specificPersonalityId!;
        safeSetState(() {});
      } else {
        if (!(widget!.previousResponse != null)) {
          _model.resultingResponseForCurrent = await ResponsesTable().queryRows(
            queryFn: (q) => q
                .eqOrNull(
                  'user',
                  currentUserUid,
                )
                .order('created_at'),
          );
          if (_model.resultingResponseForCurrent != null &&
              (_model.resultingResponseForCurrent)!.isNotEmpty) {
            context.goNamed(
              ReportWidget.routeName,
              queryParameters: {
                'previousResponse': serializeParam(
                  _model.resultingResponseForCurrent?.firstOrNull,
                  ParamType.SupabaseRow,
                ),
              }.withoutNulls,
            );
          } else {
            context.goNamed(
              HomeWidget.routeName,
              queryParameters: {
                'isFromKakaoLogout': serializeParam(
                  false,
                  ParamType.bool,
                ),
              }.withoutNulls,
            );
          }
        }
      }
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 2,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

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
        title: 'report',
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
              title: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  if ((widget!.specificPersonalityId != null) ||
                      (widget!.previousResponse != null))
                    FlutterFlowIconButton(
                      borderRadius: 8.0,
                      buttonSize: 40.0,
                      icon: Icon(
                        Icons.arrow_back,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        context.safePop();
                      },
                    ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.pushNamed(HomeWidget.routeName);
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/images/maja_logo_(2).jpg',
                        width: 118.0,
                        height: 32.0,
                        fit: BoxFit.cover,
                      ),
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
                  constraints: BoxConstraints(
                    maxWidth: 600.0,
                  ),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment(-1.0, 0),
                              child: TabBar(
                                isScrollable: true,
                                labelColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                unselectedLabelColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                                labelStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.notoSansKr(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                unselectedLabelStyle:
                                    FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.notoSansKr(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                indicatorColor: Color(0xFF303D4C),
                                tabs: [
                                  Tab(
                                    text: '베이직 보고서',
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 5.0, 0.0),
                                        child: FaIcon(
                                          FaIconData(const IconData(
                                              /* crown */ 0xf521,
                                              fontFamily: 'FontAwesomeSolid',
                                              fontPackage:
                                                  'font_awesome_flutter')),
                                          color: FlutterFlowTheme.of(context)
                                              .warning,
                                        ),
                                      ),
                                      Tab(
                                        text: '프리미엄 건강 보고서',
                                      ),
                                    ],
                                  ),
                                ],
                                controller: _model.tabBarController,
                                onTap: (i) async {
                                  [() async {}, () async {}][i]();
                                },
                              ),
                            ),
                            Expanded(
                              child: TabBarView(
                                controller: _model.tabBarController,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  FutureBuilder<List<ResponsesRow>>(
                                    future: ResponsesTable().querySingleRow(
                                      queryFn: (q) => q.eqOrNull(
                                        'user',
                                        currentUserUid,
                                      ),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 50.0,
                                            height: 50.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<ResponsesRow>
                                          conditionalBuilderResponsesRowList =
                                          snapshot.data!;

                                      final conditionalBuilderResponsesRow =
                                          conditionalBuilderResponsesRowList
                                                  .isNotEmpty
                                              ? conditionalBuilderResponsesRowList
                                                  .first
                                              : null;

                                      return Builder(
                                        builder: (context) {
                                          if (valueOrDefault<bool>(
                                            (widget!.previousResponse?.id !=
                                                    null) ||
                                                (widget!.specificPersonalityId !=
                                                    null) ||
                                                !widget!.noSurveysTaken,
                                            false,
                                          )) {
                                            return wrapWithModel(
                                              model: _model.basicReportTabModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: BasicReportTabWidget(
                                                viewSpecificPersonality: widget!
                                                    .specificPersonalityId,
                                                previousResponse:
                                                    widget!.previousResponse,
                                              ),
                                            );
                                          } else {
                                            return Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 35.0, 0.0, 0.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: Text(
                                                      '체질 분석을 먼저해주세요',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                  ),
                                                  FFButtonWidget(
                                                    onPressed: () async {
                                                      context.pushNamed(
                                                          OnboardingWidget
                                                              .routeName);
                                                    },
                                                    text: '설문 작성하기',
                                                    options: FFButtonOptions(
                                                      height: 45.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                                color: Colors
                                                                    .white,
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
                                                      elevation: 0.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ].divide(
                                                    SizedBox(height: 12.0)),
                                              ),
                                            );
                                          }
                                        },
                                      );
                                    },
                                  ),
                                  wrapWithModel(
                                    model: _model.requireReferralComponentModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: RequireReferralComponentWidget(
                                      previousResponse:
                                          widget!.previousResponse!,
                                      goToBasicTab: () async {
                                        safeSetState(() {
                                          _model.tabBarController!.animateTo(
                                            0,
                                            duration:
                                                Duration(milliseconds: 300),
                                            curve: Curves.ease,
                                          );
                                        });
                                      },
                                      widget: () => PremiumReportTabWidget(
                                        viewSpecificPersonalityId:
                                            widget!.specificPersonalityId,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      wrapWithModel(
                        model: _model.bottomBannerLessThan3RefModel,
                        updateCallback: () => safeSetState(() {}),
                        child: BottomBannerLessThan3RefWidget(),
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
