import '/admin/components/user/user_widget.dart';
import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_nav_widget.dart';
import '/components/user_table_row_component/user_table_row_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'admin_users_model.dart';
export 'admin_users_model.dart';

class AdminUsersWidget extends StatefulWidget {
  const AdminUsersWidget({super.key});

  static String routeName = 'adminUsers';
  static String routePath = '/adminUsers';

  @override
  State<AdminUsersWidget> createState() => _AdminUsersWidgetState();
}

class _AdminUsersWidgetState extends State<AdminUsersWidget> {
  late AdminUsersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AdminUsersModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.wait([
        Future(() async {
          _model.initialUsers =
              await actions.getUsersWithReferralsAndSpecificPersonality(
            _model.limit,
            0,
            _model.searchTextFieldTextController.text,
            null,
            null,
            'created_at',
            (List<int>.from([])).toList(),
          );
        }),
        Future(() async {
          _model.initialUserCount =
              await actions.getUsersWithReferralsAndSpecificPersonalityCount(
            null,
            null,
            null,
            (List<int>.from([])).toList(),
          );
        }),
      ]);
      _model.userList = _model.initialUsers!
          .toList()
          .cast<UserWithReferralsAndSpecificPersonalityRow>();
      _model.userCountResult = _model.initialUserCount;
      safeSetState(() {});
    });

    _model.searchTextFieldTextController ??= TextEditingController();
    _model.searchTextFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Title(
        title: 'adminUsers',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: SafeArea(
              top: true,
              child: FutureBuilder<List<UsersRow>>(
                future: UsersTable().querySingleRow(
                  queryFn: (q) => q.eqOrNull(
                    'id',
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
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    );
                  }
                  List<UsersRow> rowUsersRowList = snapshot.data!;

                  final rowUsersRow =
                      rowUsersRowList.isNotEmpty ? rowUsersRowList.first : null;

                  return Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.sideNavModel,
                        updateCallback: () => safeSetState(() {}),
                        updateOnChange: true,
                        child: SideNavWidget(
                          selectedNav: 4,
                        ),
                      ),
                      if (rowUsersRow?.isAdmin ?? false)
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: Container(
                              width: double.infinity,
                              constraints: BoxConstraints(
                                maxWidth: 1170.0,
                              ),
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 24.0, 16.0, 24.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 4.0),
                                          child: Text(
                                            '사용자',
                                            style: FlutterFlowTheme.of(context)
                                                .headlineMedium
                                                .override(
                                                  font: GoogleFonts.notoSansKr(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        if (!_model.showSearch)
                                          FlutterFlowIconButton(
                                            borderColor: Colors.transparent,
                                            borderRadius: 8.0,
                                            buttonSize: 40.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            icon: Icon(
                                              Icons.search_sharp,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              _model.showSearch = true;
                                              safeSetState(() {});
                                            },
                                          ),
                                        FFButtonWidget(
                                          onPressed: () async {
                                            await actions.downloadUsersAsCSV(
                                              context,
                                            );
                                          },
                                          text: 'CSV로 다운로드',
                                          icon: Icon(
                                            Icons.file_download_outlined,
                                            size: 24.0,
                                          ),
                                          options: FFButtonOptions(
                                            height: 40.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.notoSansKr(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    if (_model.showSearch)
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 0.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    width: 100.0,
                                                    child: TextFormField(
                                                      controller: _model
                                                          .searchTextFieldTextController,
                                                      focusNode: _model
                                                          .searchTextFieldFocusNode,
                                                      onChanged: (_) =>
                                                          EasyDebounce.debounce(
                                                        '_model.searchTextFieldTextController',
                                                        Duration(
                                                            milliseconds: 2000),
                                                        () async {
                                                          _model.page = 0;
                                                          safeSetState(() {});
                                                          await Future.wait([
                                                            Future(() async {
                                                              _model.supabaseUsers2 =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonality(
                                                                _model.limit,
                                                                valueOrDefault<
                                                                    int>(
                                                                  valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .page,
                                                                        0,
                                                                      ) *
                                                                      valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .limit,
                                                                        0,
                                                                      ),
                                                                  0,
                                                                ),
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .sortDropDownValue,
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                            Future(() async {
                                                              _model.supabaseUsers2Count =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonalityCount(
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                          ]);
                                                          _model.userList = _model
                                                              .supabaseUsers2!
                                                              .toList()
                                                              .cast<
                                                                  UserWithReferralsAndSpecificPersonalityRow>();
                                                          _model.userCountResult =
                                                              valueOrDefault<
                                                                  int>(
                                                            _model
                                                                .supabaseUsers2Count,
                                                            0,
                                                          );
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                      ),
                                                      autofocus: false,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        isDense: true,
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .notoSansKr(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        hintText: '이름 검색',
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .notoSansKr(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Color(
                                                                0xFF303D4C),
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                      cursorColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      validator: _model
                                                          .searchTextFieldTextControllerValidator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                ),
                                                FlutterFlowIconButton(
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderRadius: 8.0,
                                                  buttonSize: 40.0,
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .error,
                                                  icon: Icon(
                                                    Icons.search_off,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .info,
                                                    size: 24.0,
                                                  ),
                                                  onPressed: () async {
                                                    _model.showSearch = false;
                                                    safeSetState(() {});
                                                  },
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '등록 날짜',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF656868),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      FFButtonWidget(
                                                        onPressed: () async {
                                                          _model.startAt = null;
                                                          safeSetState(() {});
                                                          final _datePicked1Date =
                                                              await showDatePicker(
                                                            context: context,
                                                            initialDate:
                                                                getCurrentTimestamp,
                                                            firstDate:
                                                                DateTime(1900),
                                                            lastDate: (_model
                                                                    .endAt ??
                                                                DateTime(2050)),
                                                            builder: (context,
                                                                child) {
                                                              return wrapInMaterialDatePickerTheme(
                                                                context,
                                                                child!,
                                                                headerBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                headerForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .info,
                                                                headerTextStyle:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.notoSansKr(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              32.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .headlineLarge
                                                                              .fontStyle,
                                                                        ),
                                                                pickerBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                pickerForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                selectedDateTimeBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                selectedDateTimeForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .info,
                                                                actionButtonForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                iconSize: 24.0,
                                                              );
                                                            },
                                                          );

                                                          if (_datePicked1Date !=
                                                              null) {
                                                            safeSetState(() {
                                                              _model.datePicked1 =
                                                                  DateTime(
                                                                _datePicked1Date
                                                                    .year,
                                                                _datePicked1Date
                                                                    .month,
                                                                _datePicked1Date
                                                                    .day,
                                                              );
                                                            });
                                                          } else if (_model
                                                                  .datePicked1 !=
                                                              null) {
                                                            safeSetState(() {
                                                              _model.datePicked1 =
                                                                  getCurrentTimestamp;
                                                            });
                                                          }
                                                          _model.startAt =
                                                              _model
                                                                  .datePicked1;
                                                          _model.page = 0;
                                                          safeSetState(() {});
                                                          await Future.wait([
                                                            Future(() async {
                                                              _model.startAtUsers =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonality(
                                                                _model.limit,
                                                                valueOrDefault<
                                                                    int>(
                                                                  valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .page,
                                                                        0,
                                                                      ) *
                                                                      valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .limit,
                                                                        0,
                                                                      ),
                                                                  0,
                                                                ),
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                _model.startAt,
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .sortDropDownValue,
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                            Future(() async {
                                                              _model.startAtUsersCount =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonalityCount(
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                          ]);
                                                          _model.userList = _model
                                                              .startAtUsers!
                                                              .toList()
                                                              .cast<
                                                                  UserWithReferralsAndSpecificPersonalityRow>();
                                                          _model.userCountResult =
                                                              valueOrDefault<
                                                                  int>(
                                                            _model
                                                                .startAtUsersCount,
                                                            0,
                                                          );
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                        text: _model.startAt !=
                                                                null
                                                            ? valueOrDefault<
                                                                String>(
                                                                dateTimeFormat(
                                                                  "y MMMd H:mm",
                                                                  _model
                                                                      .startAt,
                                                                  locale: FFLocalizations.of(
                                                                          context)
                                                                      .languageCode,
                                                                ),
                                                                'No Date Selected',
                                                              )
                                                            : '날짜 선택',
                                                        options:
                                                            FFButtonOptions(
                                                          height: 40.0,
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
                                                          color: FlutterFlowTheme
                                                                  .of(context)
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
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                      ),
                                                      Text(
                                                        '~',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                      FFButtonWidget(
                                                        onPressed: () async {
                                                          _model.endAt = null;
                                                          safeSetState(() {});
                                                          final _datePicked2Date =
                                                              await showDatePicker(
                                                            context: context,
                                                            initialDate:
                                                                getCurrentTimestamp,
                                                            firstDate: (_model
                                                                    .startAt ??
                                                                DateTime(1900)),
                                                            lastDate:
                                                                DateTime(2050),
                                                            builder: (context,
                                                                child) {
                                                              return wrapInMaterialDatePickerTheme(
                                                                context,
                                                                child!,
                                                                headerBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                headerForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .info,
                                                                headerTextStyle:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.notoSansKr(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              32.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .headlineLarge
                                                                              .fontStyle,
                                                                        ),
                                                                pickerBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                pickerForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                selectedDateTimeBackgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                selectedDateTimeForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .info,
                                                                actionButtonForegroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                iconSize: 24.0,
                                                              );
                                                            },
                                                          );

                                                          if (_datePicked2Date !=
                                                              null) {
                                                            safeSetState(() {
                                                              _model.datePicked2 =
                                                                  DateTime(
                                                                _datePicked2Date
                                                                    .year,
                                                                _datePicked2Date
                                                                    .month,
                                                                _datePicked2Date
                                                                    .day,
                                                              );
                                                            });
                                                          } else if (_model
                                                                  .datePicked2 !=
                                                              null) {
                                                            safeSetState(() {
                                                              _model.datePicked2 =
                                                                  getCurrentTimestamp;
                                                            });
                                                          }
                                                          _model.endAt = _model
                                                              .datePicked2;
                                                          _model.page = 0;
                                                          safeSetState(() {});
                                                          await Future.wait([
                                                            Future(() async {
                                                              _model.endAtUsers =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonality(
                                                                _model.limit,
                                                                valueOrDefault<
                                                                    int>(
                                                                  valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .page,
                                                                        0,
                                                                      ) *
                                                                      valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .limit,
                                                                        0,
                                                                      ),
                                                                  0,
                                                                ),
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .sortDropDownValue,
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                            Future(() async {
                                                              _model.endAtUsersCount =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonalityCount(
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                          ]);
                                                          _model.userList = _model
                                                              .endAtUsers!
                                                              .toList()
                                                              .cast<
                                                                  UserWithReferralsAndSpecificPersonalityRow>();
                                                          _model.userCountResult =
                                                              valueOrDefault<
                                                                  int>(
                                                            _model
                                                                .endAtUsersCount,
                                                            0,
                                                          );
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                        text: _model.endAt !=
                                                                null
                                                            ? valueOrDefault<
                                                                String>(
                                                                dateTimeFormat(
                                                                  "y MMMd H:mm",
                                                                  _model.endAt,
                                                                  locale: FFLocalizations.of(
                                                                          context)
                                                                      .languageCode,
                                                                ),
                                                                'End At',
                                                              )
                                                            : '날짜 선택',
                                                        options:
                                                            FFButtonOptions(
                                                          height: 40.0,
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
                                                          color: FlutterFlowTheme
                                                                  .of(context)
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
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                      ),
                                                      if (valueOrDefault<bool>(
                                                        (_model.startAt !=
                                                                null) ||
                                                            (_model.endAt !=
                                                                null),
                                                        false,
                                                      ))
                                                        FlutterFlowIconButton(
                                                          borderRadius: 8.0,
                                                          buttonSize: 40.0,
                                                          fillColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .error,
                                                          icon: Icon(
                                                            Icons.close,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .info,
                                                            size: 24.0,
                                                          ),
                                                          onPressed: () async {
                                                            _model.startAt =
                                                                null;
                                                            _model.endAt = null;
                                                            _model.page = 0;
                                                            safeSetState(() {});
                                                            await Future.wait([
                                                              Future(() async {
                                                                _model.resetTimeUsers =
                                                                    await actions
                                                                        .getUsersWithReferralsAndSpecificPersonality(
                                                                  _model.limit,
                                                                  valueOrDefault<
                                                                      int>(
                                                                    valueOrDefault<
                                                                            int>(
                                                                          _model
                                                                              .page,
                                                                          0,
                                                                        ) *
                                                                        valueOrDefault<
                                                                            int>(
                                                                          _model
                                                                              .limit,
                                                                          0,
                                                                        ),
                                                                    0,
                                                                  ),
                                                                  _model
                                                                      .searchTextFieldTextController
                                                                      .text,
                                                                  functions.toUtc(
                                                                      _model
                                                                          .startAt),
                                                                  functions.toUtc(
                                                                      _model
                                                                          .endAt),
                                                                  _model
                                                                      .sortDropDownValue,
                                                                  _model
                                                                      .selectedSpecificPersonality
                                                                      .toList(),
                                                                );
                                                              }),
                                                              Future(() async {
                                                                _model.resetTimeUsersCount =
                                                                    await actions
                                                                        .getUsersWithReferralsAndSpecificPersonalityCount(
                                                                  _model
                                                                      .searchTextFieldTextController
                                                                      .text,
                                                                  functions.toUtc(
                                                                      _model
                                                                          .startAt),
                                                                  functions.toUtc(
                                                                      _model
                                                                          .endAt),
                                                                  _model
                                                                      .selectedSpecificPersonality
                                                                      .toList(),
                                                                );
                                                              }),
                                                            ]);
                                                            _model.userList = _model
                                                                .resetTimeUsers!
                                                                .toList()
                                                                .cast<
                                                                    UserWithReferralsAndSpecificPersonalityRow>();
                                                            _model.userCountResult =
                                                                valueOrDefault<
                                                                    int>(
                                                              _model
                                                                  .resetTimeUsersCount,
                                                              0,
                                                            );
                                                            safeSetState(() {});

                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ].divide(SizedBox(height: 2.0)),
                                              ),
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '정렬',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF656868),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      FlutterFlowDropDown<
                                                          String>(
                                                        controller: _model
                                                                .sortDropDownValueController ??=
                                                            FormFieldController<
                                                                String>(
                                                          _model.sortDropDownValue ??=
                                                              'created_at',
                                                        ),
                                                        options:
                                                            List<String>.from([
                                                          'created_at',
                                                          'referred_users_count'
                                                        ]),
                                                        optionLabels: [
                                                          '등록일',
                                                          '추천인 수'
                                                        ],
                                                        onChanged: (val) async {
                                                          safeSetState(() =>
                                                              _model.sortDropDownValue =
                                                                  val);
                                                          await Future.wait([
                                                            Future(() async {
                                                              _model.sortUsers =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonality(
                                                                _model.limit,
                                                                valueOrDefault<
                                                                    int>(
                                                                  valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .page,
                                                                        0,
                                                                      ) *
                                                                      valueOrDefault<
                                                                          int>(
                                                                        _model
                                                                            .limit,
                                                                        0,
                                                                      ),
                                                                  0,
                                                                ),
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .sortDropDownValue,
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                            Future(() async {
                                                              _model.sortUsersCount =
                                                                  await actions
                                                                      .getUsersWithReferralsAndSpecificPersonalityCount(
                                                                _model
                                                                    .searchTextFieldTextController
                                                                    .text,
                                                                functions.toUtc(
                                                                    _model
                                                                        .startAt),
                                                                functions.toUtc(
                                                                    _model
                                                                        .endAt),
                                                                _model
                                                                    .selectedSpecificPersonality
                                                                    .toList(),
                                                              );
                                                            }),
                                                          ]);
                                                          _model.userList = _model
                                                              .sortUsers!
                                                              .toList()
                                                              .cast<
                                                                  UserWithReferralsAndSpecificPersonalityRow>();
                                                          _model.userCountResult =
                                                              valueOrDefault<
                                                                  int>(
                                                            _model
                                                                .sortUsersCount,
                                                            0,
                                                          );
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                        width: 200.0,
                                                        height: 40.0,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                        hintText: 'Select...',
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 24.0,
                                                        ),
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        borderWidth: 0.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        hidesUnderline: true,
                                                        isOverButton: false,
                                                        isSearchable: false,
                                                        isMultiSelect: false,
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ].divide(SizedBox(height: 2.0)),
                                              ),
                                            ].divide(SizedBox(width: 24.0)),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FutureBuilder<
                                                  List<SpecificPersonalityRow>>(
                                                future:
                                                    SpecificPersonalityTable()
                                                        .queryRows(
                                                  queryFn: (q) => q,
                                                ),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (!snapshot.hasData) {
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
                                                  List<SpecificPersonalityRow>
                                                      containerSpecificPersonalityRowList =
                                                      snapshot.data!;

                                                  return Container(
                                                    decoration: BoxDecoration(),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          '8체질',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .notoSansKr(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF656868),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Builder(
                                                              builder:
                                                                  (context) {
                                                                final selectedPersonality =
                                                                    _model
                                                                        .selectedSpecificPersonality
                                                                        .toList();

                                                                return Wrap(
                                                                  spacing: 4.0,
                                                                  runSpacing:
                                                                      0.0,
                                                                  alignment:
                                                                      WrapAlignment
                                                                          .start,
                                                                  crossAxisAlignment:
                                                                      WrapCrossAlignment
                                                                          .start,
                                                                  direction: Axis
                                                                      .horizontal,
                                                                  runAlignment:
                                                                      WrapAlignment
                                                                          .start,
                                                                  verticalDirection:
                                                                      VerticalDirection
                                                                          .down,
                                                                  clipBehavior:
                                                                      Clip.none,
                                                                  children: List.generate(
                                                                      selectedPersonality
                                                                          .length,
                                                                      (selectedPersonalityIndex) {
                                                                    final selectedPersonalityItem =
                                                                        selectedPersonality[
                                                                            selectedPersonalityIndex];
                                                                    return Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          width:
                                                                              1.5,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            8.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Text(
                                                                              valueOrDefault<String>(
                                                                                containerSpecificPersonalityRowList
                                                                                    .where((e) =>
                                                                                        e.id ==
                                                                                        valueOrDefault<int>(
                                                                                          selectedPersonalityItem,
                                                                                          0,
                                                                                        ))
                                                                                    .toList()
                                                                                    .firstOrNull
                                                                                    ?.name,
                                                                                'Missing Personality Name',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.notoSansKr(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).primary,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            FlutterFlowIconButton(
                                                                              borderRadius: 8.0,
                                                                              buttonSize: 40.0,
                                                                              icon: Icon(
                                                                                Icons.close,
                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                size: 24.0,
                                                                              ),
                                                                              onPressed: () async {
                                                                                _model.removeAtIndexFromSelectedSpecificPersonality(selectedPersonalityIndex);
                                                                                safeSetState(() {});
                                                                                await Future.wait([
                                                                                  Future(() async {
                                                                                    _model.removePersonalityFilter = await actions.getUsersWithReferralsAndSpecificPersonality(
                                                                                      _model.limit,
                                                                                      valueOrDefault<int>(
                                                                                        valueOrDefault<int>(
                                                                                              _model.page,
                                                                                              0,
                                                                                            ) *
                                                                                            valueOrDefault<int>(
                                                                                              _model.limit,
                                                                                              0,
                                                                                            ),
                                                                                        0,
                                                                                      ),
                                                                                      _model.searchTextFieldTextController.text,
                                                                                      functions.toUtc(_model.startAt),
                                                                                      functions.toUtc(_model.endAt),
                                                                                      _model.sortDropDownValue,
                                                                                      _model.selectedSpecificPersonality.toList(),
                                                                                    );
                                                                                  }),
                                                                                  Future(() async {
                                                                                    _model.removePersonalityFilterCount = await actions.getUsersWithReferralsAndSpecificPersonalityCount(
                                                                                      _model.searchTextFieldTextController.text,
                                                                                      functions.toUtc(_model.startAt),
                                                                                      functions.toUtc(_model.endAt),
                                                                                      _model.selectedSpecificPersonality.toList(),
                                                                                    );
                                                                                  }),
                                                                                ]);
                                                                                _model.userList = _model.removePersonalityFilter!.toList().cast<UserWithReferralsAndSpecificPersonalityRow>();
                                                                                _model.userCountResult = valueOrDefault<int>(
                                                                                  _model.removePersonalityFilterCount,
                                                                                  0,
                                                                                );
                                                                                safeSetState(() {});

                                                                                safeSetState(() {});
                                                                              },
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }),
                                                                );
                                                              },
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child:
                                                                      FlutterFlowDropDown<
                                                                          int>(
                                                                    controller: _model
                                                                            .specificPersonalityDropDownValueController ??=
                                                                        FormFieldController<
                                                                            int>(
                                                                      _model.specificPersonalityDropDownValue ??=
                                                                          0,
                                                                    ),
                                                                    options: List<int>.from(containerSpecificPersonalityRowList
                                                                        .where((e) => valueOrDefault<bool>(
                                                                              !_model.selectedSpecificPersonality.toList().contains(e.id),
                                                                              false,
                                                                            ))
                                                                        .toList()
                                                                        .map((e) => e.id)
                                                                        .toList()),
                                                                    optionLabels: containerSpecificPersonalityRowList
                                                                        .where((e) => valueOrDefault<bool>(
                                                                              !_model.selectedSpecificPersonality.toList().contains(e.id),
                                                                              false,
                                                                            ))
                                                                        .toList()
                                                                        .map((e) => e.name)
                                                                        .withoutNulls
                                                                        .toList(),
                                                                    onChanged:
                                                                        (val) async {
                                                                      safeSetState(() =>
                                                                          _model.specificPersonalityDropDownValue =
                                                                              val);
                                                                      if (_model
                                                                              .specificPersonalityDropDownValue !=
                                                                          0) {
                                                                        _model.addToSelectedSpecificPersonality(
                                                                            _model.specificPersonalityDropDownValue!);
                                                                        safeSetState(
                                                                            () {});
                                                                        safeSetState(
                                                                            () {
                                                                          _model
                                                                              .specificPersonalityDropDownValueController
                                                                              ?.reset();
                                                                          _model.specificPersonalityDropDownValue =
                                                                              null;
                                                                        });
                                                                        await Future
                                                                            .wait([
                                                                          Future(
                                                                              () async {
                                                                            _model.addPersonalityFilter =
                                                                                await actions.getUsersWithReferralsAndSpecificPersonality(
                                                                              _model.limit,
                                                                              valueOrDefault<int>(
                                                                                valueOrDefault<int>(
                                                                                      _model.page,
                                                                                      0,
                                                                                    ) *
                                                                                    valueOrDefault<int>(
                                                                                      _model.limit,
                                                                                      0,
                                                                                    ),
                                                                                0,
                                                                              ),
                                                                              _model.searchTextFieldTextController.text,
                                                                              functions.toUtc(_model.startAt),
                                                                              functions.toUtc(_model.endAt),
                                                                              _model.sortDropDownValue,
                                                                              _model.selectedSpecificPersonality.toList(),
                                                                            );
                                                                          }),
                                                                          Future(
                                                                              () async {
                                                                            _model.addPersonalityFilterCount =
                                                                                await actions.getUsersWithReferralsAndSpecificPersonalityCount(
                                                                              _model.searchTextFieldTextController.text,
                                                                              functions.toUtc(_model.startAt),
                                                                              functions.toUtc(_model.endAt),
                                                                              _model.selectedSpecificPersonality.toList(),
                                                                            );
                                                                          }),
                                                                        ]);
                                                                        _model.userList = _model
                                                                            .addPersonalityFilter!
                                                                            .toList()
                                                                            .cast<UserWithReferralsAndSpecificPersonalityRow>();
                                                                        _model.userCountResult =
                                                                            valueOrDefault<int>(
                                                                          _model
                                                                              .addPersonalityFilterCount,
                                                                          0,
                                                                        );
                                                                        safeSetState(
                                                                            () {});
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    width:
                                                                        200.0,
                                                                    height:
                                                                        40.0,
                                                                    textStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.notoSansKr(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    hintText:
                                                                        '8체질 선택',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      size:
                                                                          24.0,
                                                                    ),
                                                                    fillColor: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    elevation:
                                                                        2.0,
                                                                    borderColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                    borderWidth:
                                                                        0.0,
                                                                    borderRadius:
                                                                        8.0,
                                                                    margin: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                    hidesUnderline:
                                                                        true,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        false,
                                                                    isMultiSelect:
                                                                        false,
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 4.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 4.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 2.0)),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ].divide(SizedBox(width: 24.0)),
                                          ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    Align(
                                      alignment: AlignmentDirectional(1.0, 0.0),
                                      child: Text(
                                        '총: ${valueOrDefault<String>(
                                          _model.userCountResult?.toString(),
                                          '0',
                                        )}명',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.notoSansKr(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 16.0, 0.0, 0.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 52.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topLeft:
                                                          Radius.circular(8.0),
                                                      topRight:
                                                          Radius.circular(8.0),
                                                    ),
                                                  ),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final header = _model
                                                          .headers
                                                          .toList();

                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: List.generate(
                                                            header.length,
                                                            (headerIndex) {
                                                          final headerItem =
                                                              header[
                                                                  headerIndex];
                                                          return Expanded(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .transparent,
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Text(
                                                                  headerItem,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .notoSansKr(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Builder(
                                                    builder: (context) {
                                                      final users = _model
                                                          .userList
                                                          .toList();

                                                      return SingleChildScrollView(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children:
                                                              List.generate(
                                                                  users.length,
                                                                  (usersIndex) {
                                                            final usersItem =
                                                                users[
                                                                    usersIndex];
                                                            return Builder(
                                                              builder:
                                                                  (context) =>
                                                                      InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  _model.userResult =
                                                                      await UsersTable()
                                                                          .queryRows(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'id',
                                                                      usersItem
                                                                          .userId,
                                                                    ),
                                                                  );
                                                                  await showDialog(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (dialogContext) {
                                                                      return Dialog(
                                                                        elevation:
                                                                            0,
                                                                        insetPadding:
                                                                            EdgeInsets.zero,
                                                                        backgroundColor:
                                                                            Colors.transparent,
                                                                        alignment:
                                                                            AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(dialogContext).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              UserWidget(
                                                                            user:
                                                                                _model.userResult!.firstOrNull!,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  );

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child:
                                                                    UserTableRowComponentWidget(
                                                                  key: Key(
                                                                      'Keybmt_${usersIndex}_of_${users.length}'),
                                                                  users:
                                                                      usersItem,
                                                                ),
                                                              ),
                                                            );
                                                          }),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          FlutterFlowIconButton(
                                            borderColor: valueOrDefault<Color>(
                                              _model.page <= 0
                                                  ? FlutterFlowTheme.of(context)
                                                      .secondaryText
                                                  : FlutterFlowTheme.of(context)
                                                      .primary,
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                            borderRadius: 8.0,
                                            buttonSize: 40.0,
                                            disabledColor: Color(0x47C0C5CE),
                                            disabledIconColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryText,
                                            icon: Icon(
                                              Icons.chevron_left,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 24.0,
                                            ),
                                            onPressed: (_model.page <= 0)
                                                ? null
                                                : () async {
                                                    _model.page =
                                                        _model.page + -1;
                                                    safeSetState(() {});
                                                    await Future.wait([
                                                      Future(() async {
                                                        _model.supabaseUsersIsNextFalse =
                                                            await actions
                                                                .getUsersWithReferralsAndSpecificPersonality(
                                                          _model.limit,
                                                          valueOrDefault<int>(
                                                            valueOrDefault<int>(
                                                                  _model.page,
                                                                  0,
                                                                ) *
                                                                valueOrDefault<
                                                                    int>(
                                                                  _model.limit,
                                                                  0,
                                                                ),
                                                            0,
                                                          ),
                                                          _model
                                                              .searchTextFieldTextController
                                                              .text,
                                                          functions.toUtc(
                                                              _model.startAt),
                                                          functions.toUtc(
                                                              _model.endAt),
                                                          _model
                                                              .sortDropDownValue,
                                                          _model
                                                              .selectedSpecificPersonality
                                                              .toList(),
                                                        );
                                                      }),
                                                      Future(() async {
                                                        _model.prevUserCount =
                                                            await actions
                                                                .getUsersWithReferralsAndSpecificPersonalityCount(
                                                          _model
                                                              .searchTextFieldTextController
                                                              .text,
                                                          functions.toUtc(
                                                              _model.startAt),
                                                          functions.toUtc(
                                                              _model.endAt),
                                                          _model
                                                              .selectedSpecificPersonality
                                                              .toList(),
                                                        );
                                                      }),
                                                    ]);
                                                    _model.userList = _model
                                                        .supabaseUsersIsNextFalse!
                                                        .toList()
                                                        .cast<
                                                            UserWithReferralsAndSpecificPersonalityRow>();
                                                    _model.userCountResult =
                                                        _model.prevUserCount;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                valueOrDefault<String>(
                                                  (valueOrDefault<int>(
                                                            _model.page,
                                                            0,
                                                          ) +
                                                          1)
                                                      .toString(),
                                                  '1',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                              Text(
                                                '페이지',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .notoSansKr(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ],
                                          ),
                                          FlutterFlowIconButton(
                                            borderColor: valueOrDefault<Color>(
                                              _model.userCountResult! <=
                                                      valueOrDefault<int>(
                                                        (valueOrDefault<int>(
                                                                  _model.page,
                                                                  0,
                                                                ) +
                                                                1) *
                                                            valueOrDefault<int>(
                                                              _model.limit,
                                                              0,
                                                            ),
                                                        0,
                                                      )
                                                  ? FlutterFlowTheme.of(context)
                                                      .secondaryText
                                                  : FlutterFlowTheme.of(context)
                                                      .primary,
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                            borderRadius: 8.0,
                                            buttonSize: 40.0,
                                            disabledColor: Color(0x47C0C5CE),
                                            disabledIconColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryText,
                                            icon: Icon(
                                              Icons.chevron_right,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 24.0,
                                            ),
                                            onPressed: (_model
                                                        .userCountResult! <=
                                                    valueOrDefault<int>(
                                                      (valueOrDefault<int>(
                                                                _model.page,
                                                                0,
                                                              ) +
                                                              1) *
                                                          valueOrDefault<int>(
                                                            _model.limit,
                                                            0,
                                                          ),
                                                      0,
                                                    ))
                                                ? null
                                                : () async {
                                                    _model.page =
                                                        _model.page + 1;
                                                    safeSetState(() {});
                                                    await Future.wait([
                                                      Future(() async {
                                                        _model.nextUsers =
                                                            await actions
                                                                .getUsersWithReferralsAndSpecificPersonality(
                                                          20,
                                                          valueOrDefault<int>(
                                                            valueOrDefault<int>(
                                                                  _model.page,
                                                                  0,
                                                                ) *
                                                                valueOrDefault<
                                                                    int>(
                                                                  _model.limit,
                                                                  0,
                                                                ),
                                                            0,
                                                          ),
                                                          _model
                                                              .searchTextFieldTextController
                                                              .text,
                                                          functions.toUtc(
                                                              _model.startAt),
                                                          functions.toUtc(
                                                              _model.endAt),
                                                          _model
                                                              .sortDropDownValue,
                                                          _model
                                                              .selectedSpecificPersonality
                                                              .toList(),
                                                        );
                                                      }),
                                                      Future(() async {
                                                        _model.nextUsersCount =
                                                            await actions
                                                                .getUsersWithReferralsAndSpecificPersonalityCount(
                                                          _model
                                                              .searchTextFieldTextController
                                                              .text,
                                                          functions.toUtc(
                                                              _model.startAt),
                                                          functions.toUtc(
                                                              _model.endAt),
                                                          _model
                                                              .selectedSpecificPersonality
                                                              .toList(),
                                                        );
                                                      }),
                                                    ]);
                                                    _model.userList = _model
                                                        .nextUsers!
                                                        .toList()
                                                        .cast<
                                                            UserWithReferralsAndSpecificPersonalityRow>();
                                                    _model.userCountResult =
                                                        _model.nextUsersCount;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ));
  }
}
