import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'characteristic_component_widget.dart'
    show CharacteristicComponentWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CharacteristicComponentModel
    extends FlutterFlowModel<CharacteristicComponentWidget> {
  ///  Local state fields for this component.

  SpecificPersonalityRow? specificPersonality;

  List<CharacteristicDetailsRow> characteristicDetails = [];
  void addToCharacteristicDetails(CharacteristicDetailsRow item) =>
      characteristicDetails.add(item);
  void removeFromCharacteristicDetails(CharacteristicDetailsRow item) =>
      characteristicDetails.remove(item);
  void removeAtIndexFromCharacteristicDetails(int index) =>
      characteristicDetails.removeAt(index);
  void insertAtIndexInCharacteristicDetails(
          int index, CharacteristicDetailsRow item) =>
      characteristicDetails.insert(index, item);
  void updateCharacteristicDetailsAtIndex(
          int index, Function(CharacteristicDetailsRow) updateFn) =>
      characteristicDetails[index] = updateFn(characteristicDetails[index]);

  List<CharacteristicRow> characteristic = [];
  void addToCharacteristic(CharacteristicRow item) => characteristic.add(item);
  void removeFromCharacteristic(CharacteristicRow item) =>
      characteristic.remove(item);
  void removeAtIndexFromCharacteristic(int index) =>
      characteristic.removeAt(index);
  void insertAtIndexInCharacteristic(int index, CharacteristicRow item) =>
      characteristic.insert(index, item);
  void updateCharacteristicAtIndex(
          int index, Function(CharacteristicRow) updateFn) =>
      characteristic[index] = updateFn(characteristic[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in CharacteristicComponent widget.
  List<SpecificPersonalityRow>? specificPersonalityResult;
  // Stores action output result for [Backend Call - Query Rows] action in CharacteristicComponent widget.
  List<CharacteristicRow>? characteristicResult;
  // Stores action output result for [Backend Call - Query Rows] action in CharacteristicComponent widget.
  List<CharacteristicDetailsRow>? characteristicDetailsResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
