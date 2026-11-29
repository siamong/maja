import '/components/store_filter_tile_component/store_filter_tile_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'store_filter_gender_bottom_sheet_component_widget.dart'
    show StoreFilterGenderBottomSheetComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreFilterGenderBottomSheetComponentModel
    extends FlutterFlowModel<StoreFilterGenderBottomSheetComponentWidget> {
  ///  Local state fields for this component.

  String? selectedGender;

  List<String> genders = ['남녀공통', '여성', '남성'];
  void addToGenders(String item) => genders.add(item);
  void removeFromGenders(String item) => genders.remove(item);
  void removeAtIndexFromGenders(int index) => genders.removeAt(index);
  void insertAtIndexInGenders(int index, String item) =>
      genders.insert(index, item);
  void updateGendersAtIndex(int index, Function(String) updateFn) =>
      genders[index] = updateFn(genders[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
