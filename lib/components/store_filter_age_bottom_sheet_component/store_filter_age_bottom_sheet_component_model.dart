import '/backend/supabase/supabase.dart';
import '/components/store_filter_tile_component/store_filter_tile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'store_filter_age_bottom_sheet_component_widget.dart'
    show StoreFilterAgeBottomSheetComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreFilterAgeBottomSheetComponentModel
    extends FlutterFlowModel<StoreFilterAgeBottomSheetComponentWidget> {
  ///  Local state fields for this component.

  List<String> ages = [];
  void addToAges(String item) => ages.add(item);
  void removeFromAges(String item) => ages.remove(item);
  void removeAtIndexFromAges(int index) => ages.removeAt(index);
  void insertAtIndexInAges(int index, String item) => ages.insert(index, item);
  void updateAgesAtIndex(int index, Function(String) updateFn) =>
      ages[index] = updateFn(ages[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
