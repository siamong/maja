import '/admin/components/store_item_form_component/store_item_form_component_widget.dart';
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
import '/custom_code/actions/index.dart' as actions;
import 'admin_store_widget.dart' show AdminStoreWidget;
import 'dart:async';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminStoreModel extends FlutterFlowModel<AdminStoreWidget> {
  ///  Local state fields for this page.

  List<StoreItemWithNumOfClicksRow> storeItemsState = [];
  void addToStoreItemsState(StoreItemWithNumOfClicksRow item) =>
      storeItemsState.add(item);
  void removeFromStoreItemsState(StoreItemWithNumOfClicksRow item) =>
      storeItemsState.remove(item);
  void removeAtIndexFromStoreItemsState(int index) =>
      storeItemsState.removeAt(index);
  void insertAtIndexInStoreItemsState(
          int index, StoreItemWithNumOfClicksRow item) =>
      storeItemsState.insert(index, item);
  void updateStoreItemsStateAtIndex(
          int index, Function(StoreItemWithNumOfClicksRow) updateFn) =>
      storeItemsState[index] = updateFn(storeItemsState[index]);

  int? page = 0;

  int? storeItemsCount = 0;

  int? limit = 25;

  ///  State fields for stateful widgets in this page.

  // Model for sideNav component.
  late SideNavModel sideNavModel;
  // State field(s) for SearchTextField widget.
  FocusNode? searchTextFieldFocusNode;
  TextEditingController? searchTextFieldTextController;
  String? Function(BuildContext, String?)?
      searchTextFieldTextControllerValidator;
  // State field(s) for Category_DropDown widget.
  List<String>? categoryDropDownValue;
  FormFieldController<List<String>>? categoryDropDownValueController;
  // State field(s) for GenPersonality_DropDown widget.
  List<int>? genPersonalityDropDownValue;
  FormFieldController<List<int>>? genPersonalityDropDownValueController;
  Completer<List<StoreCategoryPriorityRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<StoreItemRow>? updateStoreItem;

  @override
  void initState(BuildContext context) {
    sideNavModel = createModel(context, () => SideNavModel());
  }

  @override
  void dispose() {
    sideNavModel.dispose();
    searchTextFieldFocusNode?.dispose();
    searchTextFieldTextController?.dispose();
  }

  /// Action blocks.
  Future refreshResults(BuildContext context) async {
    int? resultingCount;
    List<StoreItemWithNumOfClicksRow>? resultingItems;

    await Future.wait([
      Future(() async {
        resultingCount = await actions.getAdminStoreItemsCount(
          searchTextFieldTextController.text,
          categoryDropDownValue?.toList(),
          genPersonalityDropDownValue?.toList(),
        );
      }),
      Future(() async {
        resultingItems = await actions.getAdminStoreItems(
          limit!,
          page!,
          searchTextFieldTextController.text,
          categoryDropDownValue?.toList(),
          genPersonalityDropDownValue?.toList(),
        );
      }),
    ]);
    storeItemsCount = resultingCount;
    storeItemsState =
        resultingItems!.toList().cast<StoreItemWithNumOfClicksRow>();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
