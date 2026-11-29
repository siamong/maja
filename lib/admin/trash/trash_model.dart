import '/admin/components/store_item_form_component/store_item_form_component_widget.dart';
import '/admin/components/store_item_list_tile/store_item_list_tile_widget.dart';
import '/admin/store_category_priority/store_category_priority_widget.dart';
import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_nav_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'trash_widget.dart' show TrashWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TrashModel extends FlutterFlowModel<TrashWidget> {
  ///  Local state fields for this page.

  bool showSearch = false;

  ///  State fields for stateful widgets in this page.

  // Model for sideNav component.
  late SideNavModel sideNavModel;
  // State field(s) for SurveyDropDown widget.
  String? surveyDropDownValue;
  FormFieldController<String>? surveyDropDownValueController;
  bool requestCompleted1 = false;
  String? requestLastUniqueKey1;
  // State field(s) for SearchTextField widget.
  FocusNode? searchTextFieldFocusNode;
  TextEditingController? searchTextFieldTextController;
  String? Function(BuildContext, String?)?
      searchTextFieldTextControllerValidator;
  Completer<List<StoreCategoryPriorityRow>>? requestCompleter2;

  /// Query cache managers for this widget.

  final _productCategoryManager = FutureRequestManager<List<StoreItemRow>>();
  Future<List<StoreItemRow>> productCategory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<StoreItemRow>> Function() requestFn,
  }) =>
      _productCategoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearProductCategoryCache() => _productCategoryManager.clear();
  void clearProductCategoryCacheKey(String? uniqueKey) =>
      _productCategoryManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    sideNavModel = createModel(context, () => SideNavModel());
  }

  @override
  void dispose() {
    sideNavModel.dispose();
    searchTextFieldFocusNode?.dispose();
    searchTextFieldTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearProductCategoryCache();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleted1;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
