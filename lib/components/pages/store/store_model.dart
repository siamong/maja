import '/backend/supabase/supabase.dart';
import '/components/bottom_banner_less_than3_ref_widget.dart';
import '/components/side_navigation/side_navigation_widget.dart';
import '/components/store_listing_with_filter/store_listing_with_filter_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'store_widget.dart' show StoreWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreModel extends FlutterFlowModel<StoreWidget> {
  ///  Local state fields for this page.

  List<String> ages = [];
  void addToAges(String item) => ages.add(item);
  void removeFromAges(String item) => ages.remove(item);
  void removeAtIndexFromAges(int index) => ages.removeAt(index);
  void insertAtIndexInAges(int index, String item) => ages.insert(index, item);
  void updateAgesAtIndex(int index, Function(String) updateFn) =>
      ages[index] = updateFn(ages[index]);

  String? genderSelected;

  List<int> constitutionSelected = [];
  void addToConstitutionSelected(int item) => constitutionSelected.add(item);
  void removeFromConstitutionSelected(int item) =>
      constitutionSelected.remove(item);
  void removeAtIndexFromConstitutionSelected(int index) =>
      constitutionSelected.removeAt(index);
  void insertAtIndexInConstitutionSelected(int index, int item) =>
      constitutionSelected.insert(index, item);
  void updateConstitutionSelectedAtIndex(int index, Function(int) updateFn) =>
      constitutionSelected[index] = updateFn(constitutionSelected[index]);

  List<String> tagsSelected = [];
  void addToTagsSelected(String item) => tagsSelected.add(item);
  void removeFromTagsSelected(String item) => tagsSelected.remove(item);
  void removeAtIndexFromTagsSelected(int index) => tagsSelected.removeAt(index);
  void insertAtIndexInTagsSelected(int index, String item) =>
      tagsSelected.insert(index, item);
  void updateTagsSelectedAtIndex(int index, Function(String) updateFn) =>
      tagsSelected[index] = updateFn(tagsSelected[index]);

  List<int> genPersonalitySelected = [];
  void addToGenPersonalitySelected(int item) =>
      genPersonalitySelected.add(item);
  void removeFromGenPersonalitySelected(int item) =>
      genPersonalitySelected.remove(item);
  void removeAtIndexFromGenPersonalitySelected(int index) =>
      genPersonalitySelected.removeAt(index);
  void insertAtIndexInGenPersonalitySelected(int index, int item) =>
      genPersonalitySelected.insert(index, item);
  void updateGenPersonalitySelectedAtIndex(int index, Function(int) updateFn) =>
      genPersonalitySelected[index] = updateFn(genPersonalitySelected[index]);

  String? category;

  ///  State fields for stateful widgets in this page.

  // Model for SideNavigation component.
  late SideNavigationModel sideNavigationModel;
  // Model for StoreListingWithFilter component.
  late StoreListingWithFilterModel storeListingWithFilterModel;
  // Model for BottomBannerLessThan3Ref component.
  late BottomBannerLessThan3RefModel bottomBannerLessThan3RefModel;

  @override
  void initState(BuildContext context) {
    sideNavigationModel = createModel(context, () => SideNavigationModel());
    storeListingWithFilterModel =
        createModel(context, () => StoreListingWithFilterModel());
    bottomBannerLessThan3RefModel =
        createModel(context, () => BottomBannerLessThan3RefModel());
  }

  @override
  void dispose() {
    sideNavigationModel.dispose();
    storeListingWithFilterModel.dispose();
    bottomBannerLessThan3RefModel.dispose();
  }
}
