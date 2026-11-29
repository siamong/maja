import '/backend/supabase/supabase.dart';
import '/components/store_filter_age_bottom_sheet_component/store_filter_age_bottom_sheet_component_widget.dart';
import '/components/store_filter_constitution_bottom_sheet_component/store_filter_constitution_bottom_sheet_component_widget.dart';
import '/components/store_filter_gen_personlity/store_filter_gen_personlity_widget.dart';
import '/components/store_filter_gender_bottom_sheet_component/store_filter_gender_bottom_sheet_component_widget.dart';
import '/components/store_filter_tag_bottom_sheet_component/store_filter_tag_bottom_sheet_component_widget.dart';
import '/components/store_list_tile_component/store_list_tile_component_widget.dart';
import '/components/store_screen_filter_button_component/store_screen_filter_button_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'store_listing_with_filter_model.dart';
export 'store_listing_with_filter_model.dart';

class StoreListingWithFilterWidget extends StatefulWidget {
  const StoreListingWithFilterWidget({
    super.key,
    this.category,
  });

  final String? category;

  @override
  State<StoreListingWithFilterWidget> createState() =>
      _StoreListingWithFilterWidgetState();
}

class _StoreListingWithFilterWidgetState
    extends State<StoreListingWithFilterWidget> {
  late StoreListingWithFilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StoreListingWithFilterModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget!.category != null && widget!.category != '') {
        _model.category = widget!.category!;
        _model.storeItemsResults = await actions.getStoreItems(
          (List<String>.from([])).toList(),
          '',
          (List<int>.from([])).toList(),
          (List<String>.from([])).toList(),
          _model.category,
          (List<int>.from([])).toList(),
        );
        _model.storeItems =
            _model.storeItemsResults!.toList().cast<StoreItemRow>();
        safeSetState(() {});
      } else {
        _model.distinctCatRes = await DistinctStoreCategoryTable().queryRows(
          queryFn: (q) => q.order('priority', ascending: true),
        );
        _model.category = _model.distinctCatRes!.firstOrNull!.category!;
        _model.storeItemsResults2 = await actions.getStoreItems(
          (List<String>.from([])).toList(),
          '',
          (List<int>.from([])).toList(),
          (List<String>.from([])).toList(),
          _model.category,
          (List<int>.from([])).toList(),
        );
        _model.storeItems =
            _model.storeItemsResults2!.toList().cast<StoreItemRow>();
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<List<DistinctStoreCategoryRow>>(
              future: DistinctStoreCategoryTable().queryRows(
                queryFn: (q) => q.order('priority', ascending: true),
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
                List<DistinctStoreCategoryRow> rowDistinctStoreCategoryRowList =
                    snapshot.data!;

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                            rowDistinctStoreCategoryRowList.length, (rowIndex) {
                      final rowDistinctStoreCategoryRow =
                          rowDistinctStoreCategoryRowList[rowIndex];
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.category =
                              rowDistinctStoreCategoryRow.category!;
                          safeSetState(() {});
                          _model.storeItemsResultState =
                              await actions.getStoreItems(
                            _model.ages.toList(),
                            _model.genderSeleceted,
                            _model.constitutionSelected.toList(),
                            _model.tagsSelected.toList(),
                            _model.category,
                            _model.genPersonalitySelected.toList(),
                          );
                          _model.storeItems = _model.storeItemsResultState!
                              .toList()
                              .cast<StoreItemRow>();
                          safeSetState(() {});

                          safeSetState(() {});
                        },
                        child: Container(
                          height: 50.0,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  rowDistinctStoreCategoryRow.category,
                                  'No Category',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      font: GoogleFonts.notoSansKr(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                      color: _model.category ==
                                              rowDistinctStoreCategoryRow
                                                  .category
                                          ? FlutterFlowTheme.of(context)
                                              .primaryText
                                          : FlutterFlowTheme.of(context)
                                              .secondaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                              ),
                              if (kDebugMode && isiOS)
                                SizedBox(
                                  width: 100.0,
                                  child: Divider(
                                    height: 1.1,
                                    thickness: 2.0,
                                    color: _model.category ==
                                            rowDistinctStoreCategoryRow.category
                                        ? Color(0xFF303D4C)
                                        : Colors.transparent,
                                  ),
                                ),
                            ].divide(SizedBox(height: 10.0)),
                          ),
                        ),
                      );
                    })
                        .divide(SizedBox(width: 12.0))
                        .addToStart(SizedBox(width: 14.0)),
                  ),
                );
              },
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          isDismissible: false,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: StoreFilterAgeBottomSheetComponentWidget(
                                initialSelelected: _model.ages,
                              ),
                            );
                          },
                        ).then((value) =>
                            safeSetState(() => _model.ageFilterResult = value));

                        if (_model.ageFilterResult != null &&
                            (_model.ageFilterResult)!.isNotEmpty) {
                          _model.ages =
                              _model.ageFilterResult!.toList().cast<String>();
                          safeSetState(() {});
                          _model.storeItemsResult = await actions.getStoreItems(
                            _model.ages.toList(),
                            _model.genderSeleceted,
                            _model.constitutionSelected.toList(),
                            _model.tagsSelected.toList(),
                            _model.category,
                            _model.genPersonalitySelected.toList(),
                          );
                          _model.storeItems = _model.storeItemsResult!
                              .toList()
                              .cast<StoreItemRow>();
                          safeSetState(() {});
                        } else {
                          _model.ages = [];
                          safeSetState(() {});
                          _model.storeItemsResultA =
                              await actions.getStoreItems(
                            _model.ages.toList(),
                            _model.genderSeleceted,
                            _model.constitutionSelected.toList(),
                            _model.tagsSelected.toList(),
                            _model.category,
                            _model.genPersonalitySelected.toList(),
                          );
                          _model.storeItems = _model.storeItemsResultA!
                              .toList()
                              .cast<StoreItemRow>();
                          safeSetState(() {});
                        }

                        safeSetState(() {});
                      },
                      child: wrapWithModel(
                        model: _model.agesModel,
                        updateCallback: () => safeSetState(() {}),
                        child: StoreScreenFilterButtonComponentWidget(
                          text: valueOrDefault<String>(
                            _model.ages.isNotEmpty
                                ? ((List<String> strings) {
                                    return strings.join(', ');
                                  }(_model.ages.toList()))
                                : '연령대',
                            '연령대',
                          ),
                          isSelected: _model.ages.isNotEmpty,
                        ),
                      ),
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          isDismissible: false,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child:
                                  StoreFilterGenderBottomSheetComponentWidget(
                                initialSelelected: _model.genderSeleceted,
                              ),
                            );
                          },
                        ).then((value) => safeSetState(
                            () => _model.genderFilterResult = value));

                        _model.genderSeleceted = _model.genderFilterResult;
                        safeSetState(() {});
                        _model.storeItemsResult2 = await actions.getStoreItems(
                          _model.ages.toList(),
                          _model.genderSeleceted,
                          _model.constitutionSelected.toList(),
                          _model.tagsSelected.toList(),
                          _model.category,
                          _model.genPersonalitySelected.toList(),
                        );
                        _model.storeItems = _model.storeItemsResult2!
                            .toList()
                            .cast<StoreItemRow>();
                        safeSetState(() {});

                        safeSetState(() {});
                      },
                      child: wrapWithModel(
                        model: _model.genderModel,
                        updateCallback: () => safeSetState(() {}),
                        child: StoreScreenFilterButtonComponentWidget(
                          text: valueOrDefault<String>(
                            _model.genderSeleceted,
                            '성별',
                          ),
                          isSelected: _model.genderSeleceted != null &&
                              _model.genderSeleceted != '',
                        ),
                      ),
                    ),
                    if (kDebugMode)
                      FutureBuilder<List<SpecificPersonalityRow>>(
                        future: SpecificPersonalityTable().queryRows(
                          queryFn: (q) => q,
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
                          List<SpecificPersonalityRow>
                              containerSpecificPersonalityRowList =
                              snapshot.data!;

                          return Container(
                            decoration: BoxDecoration(),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  isDismissible: false,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child:
                                          StoreFilterConstitutionBottomSheetComponentWidget(
                                        initialSelelected:
                                            (List<int> constitus) {
                                          return constitus
                                              .map((e) => e.toString())
                                              .toList();
                                        }(_model.constitutionSelected.toList()),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() =>
                                    _model.constitutionFilterResult = value));

                                if (_model.constitutionFilterResult != null &&
                                    (_model.constitutionFilterResult)!
                                        .isNotEmpty) {
                                  _model.constitutionSelected =
                                      (_model.constitutionFilterResult!)
                                          .toList()
                                          .map(int.parse)
                                          .toList()
                                          .cast<int>();
                                  safeSetState(() {});
                                  _model.storeItemsResult3 =
                                      await actions.getStoreItems(
                                    _model.ages.toList(),
                                    _model.genderSeleceted,
                                    _model.constitutionSelected.toList(),
                                    _model.tagsSelected.toList(),
                                    _model.category,
                                    _model.genPersonalitySelected.toList(),
                                  );
                                  _model.storeItems = _model.storeItemsResult3!
                                      .toList()
                                      .cast<StoreItemRow>();
                                  safeSetState(() {});
                                } else {
                                  _model.constitutionSelected = [];
                                  safeSetState(() {});
                                  _model.storeItemsResult3A =
                                      await actions.getStoreItems(
                                    _model.ages.toList(),
                                    _model.genderSeleceted,
                                    _model.constitutionSelected.toList(),
                                    _model.tagsSelected.toList(),
                                    _model.category,
                                    _model.genPersonalitySelected.toList(),
                                  );
                                  _model.storeItems = _model.storeItemsResult3A!
                                      .toList()
                                      .cast<StoreItemRow>();
                                  safeSetState(() {});
                                }

                                safeSetState(() {});
                              },
                              child: wrapWithModel(
                                model: _model.constitutionModel,
                                updateCallback: () => safeSetState(() {}),
                                child: StoreScreenFilterButtonComponentWidget(
                                  text: valueOrDefault<String>(
                                    _model.constitutionSelected.isNotEmpty
                                        ? ((List<int> constitutionsSelected,
                                                List<String>
                                                    specificPersonalityName,
                                                List<int>
                                                    specificPersonalityIds) {
                                            return constitutionsSelected
                                                .map((id) =>
                                                    specificPersonalityName[
                                                        specificPersonalityIds
                                                            .indexOf(id)])
                                                .join(', ');
                                          }(
                                            _model.constitutionSelected
                                                .toList(),
                                            containerSpecificPersonalityRowList
                                                .map((e) =>
                                                    valueOrDefault<String>(
                                                      e.name,
                                                      'No Name',
                                                    ))
                                                .toList(),
                                            containerSpecificPersonalityRowList
                                                .map((e) => valueOrDefault<int>(
                                                      e.id,
                                                      0,
                                                    ))
                                                .toList()))
                                        : '체질',
                                    '체질',
                                  ),
                                  isSelected:
                                      _model.constitutionSelected.isNotEmpty,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    FutureBuilder<List<GeneralPersonalityRow>>(
                      future: GeneralPersonalityTable().queryRows(
                        queryFn: (q) => q,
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
                        List<GeneralPersonalityRow>
                            containerGeneralPersonalityRowList = snapshot.data!;

                        return Container(
                          decoration: BoxDecoration(),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await showModalBottomSheet(
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                isDismissible: false,
                                enableDrag: false,
                                context: context,
                                builder: (context) {
                                  return Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: StoreFilterGenPersonlityWidget(
                                      initialSelelected: (List<int> constitus) {
                                        return constitus
                                            .map((e) => e.toString())
                                            .toList();
                                      }(_model.genPersonalitySelected.toList()),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(
                                  () => _model.genPersonalityResult = value));

                              if (_model.genPersonalityResult != null &&
                                  (_model.genPersonalityResult)!.isNotEmpty) {
                                _model.genPersonalitySelected =
                                    (_model.genPersonalityResult!)
                                        .toList()
                                        .map(int.parse)
                                        .toList()
                                        .cast<int>();
                                safeSetState(() {});
                                _model.storeItemsGenPersonality =
                                    await actions.getStoreItems(
                                  _model.ages.toList(),
                                  _model.genderSeleceted,
                                  _model.constitutionSelected.toList(),
                                  _model.tagsSelected.toList(),
                                  _model.category,
                                  _model.genPersonalitySelected.toList(),
                                );
                                _model.storeItems = _model
                                    .storeItemsGenPersonality!
                                    .toList()
                                    .cast<StoreItemRow>();
                                safeSetState(() {});
                              } else {
                                _model.genPersonalitySelected = [];
                                safeSetState(() {});
                                _model.storeItemsNoGenPersonality =
                                    await actions.getStoreItems(
                                  _model.ages.toList(),
                                  _model.genderSeleceted,
                                  _model.constitutionSelected.toList(),
                                  _model.tagsSelected.toList(),
                                  _model.category,
                                  _model.genPersonalitySelected.toList(),
                                );
                                _model.storeItems = _model
                                    .storeItemsNoGenPersonality!
                                    .toList()
                                    .cast<StoreItemRow>();
                                safeSetState(() {});
                              }

                              safeSetState(() {});
                            },
                            child: wrapWithModel(
                              model: _model.generalPersonalityFilterModel,
                              updateCallback: () => safeSetState(() {}),
                              child: StoreScreenFilterButtonComponentWidget(
                                text: valueOrDefault<String>(
                                  _model.genPersonalitySelected.isNotEmpty
                                      ? ((List<int> constitutionsSelected,
                                              List<String>
                                                  specificPersonalityName,
                                              List<int>
                                                  specificPersonalityIds) {
                                          return constitutionsSelected
                                              .map((id) =>
                                                  specificPersonalityName[
                                                      specificPersonalityIds
                                                          .indexOf(id)])
                                              .join(', ');
                                        }(
                                          _model.genPersonalitySelected
                                              .toList(),
                                          containerGeneralPersonalityRowList
                                              .map(
                                                  (e) => valueOrDefault<String>(
                                                        e.name,
                                                        'No Name',
                                                      ))
                                              .toList(),
                                          containerGeneralPersonalityRowList
                                              .map((e) => valueOrDefault<int>(
                                                    e.id,
                                                    0,
                                                  ))
                                              .toList()))
                                      : '사상체질',
                                  '사상체질',
                                ),
                                isSelected:
                                    _model.genPersonalitySelected.isNotEmpty,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          isDismissible: false,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: StoreFilterTagBottomSheetComponentWidget(
                                initialSelelected: _model.tagsSelected,
                              ),
                            );
                          },
                        ).then((value) =>
                            safeSetState(() => _model.tagFilterResult = value));

                        if (_model.tagFilterResult != null &&
                            (_model.tagFilterResult)!.isNotEmpty) {
                          _model.tagsSelected =
                              _model.tagFilterResult!.toList().cast<String>();
                          safeSetState(() {});
                          _model.storeItemsResult4 =
                              await actions.getStoreItems(
                            _model.ages.toList(),
                            _model.genderSeleceted,
                            _model.constitutionSelected.toList(),
                            _model.tagsSelected.toList(),
                            _model.category,
                            _model.genPersonalitySelected.toList(),
                          );
                          _model.storeItems = _model.storeItemsResult4!
                              .toList()
                              .cast<StoreItemRow>();
                          safeSetState(() {});
                        } else {
                          _model.tagsSelected = [];
                          safeSetState(() {});
                          _model.storeItemsResult4A =
                              await actions.getStoreItems(
                            _model.ages.toList(),
                            _model.genderSeleceted,
                            _model.constitutionSelected.toList(),
                            _model.tagsSelected.toList(),
                            _model.category,
                            _model.genPersonalitySelected.toList(),
                          );
                          _model.storeItems = _model.storeItemsResult4A!
                              .toList()
                              .cast<StoreItemRow>();
                          safeSetState(() {});
                        }

                        safeSetState(() {});
                      },
                      child: wrapWithModel(
                        model: _model.healthConcernsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: StoreScreenFilterButtonComponentWidget(
                          text: valueOrDefault<String>(
                            _model.tagsSelected.isNotEmpty
                                ? ((List<String> strings) {
                                    return strings.join(', ');
                                  }(_model.tagsSelected.toList()))
                                : '건강고민',
                            '건강고민',
                          ),
                          isSelected: _model.tagsSelected.isNotEmpty,
                        ),
                      ),
                    ),
                  ]
                      .divide(SizedBox(width: 8.0))
                      .addToStart(SizedBox(width: 12.0))
                      .addToEnd(SizedBox(width: 12.0)),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Builder(
                        builder: (context) {
                          final storeItem = _model.storeItems.toList();

                          return Wrap(
                            spacing: 0.0,
                            runSpacing: 24.0,
                            alignment: WrapAlignment.start,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            direction: Axis.horizontal,
                            runAlignment: WrapAlignment.start,
                            verticalDirection: VerticalDirection.down,
                            clipBehavior: Clip.none,
                            children: List.generate(storeItem.length,
                                (storeItemIndex) {
                              final storeItemItem = storeItem[storeItemIndex];
                              return Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 24.0, 0.0, 0.0),
                                child: Container(
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.45,
                                  constraints: BoxConstraints(
                                    maxWidth: 250.0,
                                  ),
                                  decoration: BoxDecoration(),
                                  child: StoreListTileComponentWidget(
                                    key: Key(
                                        'Keyv54_${storeItemIndex}_of_${storeItem.length}'),
                                    storeItem: storeItemItem,
                                  ),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ].addToEnd(SizedBox(height: 36.0)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
