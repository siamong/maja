import '/backend/supabase/supabase.dart';
import '/components/store_filter_tile_component/store_filter_tile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'store_filter_constitution_bottom_sheet_component_widget.dart'
    show StoreFilterConstitutionBottomSheetComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreFilterConstitutionBottomSheetComponentModel extends FlutterFlowModel<
    StoreFilterConstitutionBottomSheetComponentWidget> {
  ///  Local state fields for this component.

  List<String> constitutionsSelected = [];
  void addToConstitutionsSelected(String item) =>
      constitutionsSelected.add(item);
  void removeFromConstitutionsSelected(String item) =>
      constitutionsSelected.remove(item);
  void removeAtIndexFromConstitutionsSelected(int index) =>
      constitutionsSelected.removeAt(index);
  void insertAtIndexInConstitutionsSelected(int index, String item) =>
      constitutionsSelected.insert(index, item);
  void updateConstitutionsSelectedAtIndex(
          int index, Function(String) updateFn) =>
      constitutionsSelected[index] = updateFn(constitutionsSelected[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
