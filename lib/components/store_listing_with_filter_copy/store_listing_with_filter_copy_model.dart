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
import 'store_listing_with_filter_copy_widget.dart'
    show StoreListingWithFilterCopyWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreListingWithFilterCopyModel
    extends FlutterFlowModel<StoreListingWithFilterCopyWidget> {
  ///  Local state fields for this component.

  List<String> ages = [];
  void addToAges(String item) => ages.add(item);
  void removeFromAges(String item) => ages.remove(item);
  void removeAtIndexFromAges(int index) => ages.removeAt(index);
  void insertAtIndexInAges(int index, String item) => ages.insert(index, item);
  void updateAgesAtIndex(int index, Function(String) updateFn) =>
      ages[index] = updateFn(ages[index]);

  String? genderSeleceted;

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

  String category = 'general';

  List<StoreItemRow> storeItems = [];
  void addToStoreItems(StoreItemRow item) => storeItems.add(item);
  void removeFromStoreItems(StoreItemRow item) => storeItems.remove(item);
  void removeAtIndexFromStoreItems(int index) => storeItems.removeAt(index);
  void insertAtIndexInStoreItems(int index, StoreItemRow item) =>
      storeItems.insert(index, item);
  void updateStoreItemsAtIndex(int index, Function(StoreItemRow) updateFn) =>
      storeItems[index] = updateFn(storeItems[index]);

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

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getStoreItems] action in StoreListingWithFilterCopy widget.
  List<StoreItemRow>? storeItemsResults;
  // Stores action output result for [Backend Call - Query Rows] action in StoreListingWithFilterCopy widget.
  List<DistinctStoreCategoryRow>? distinctCatRes;
  // Stores action output result for [Custom Action - getStoreItems] action in StoreListingWithFilterCopy widget.
  List<StoreItemRow>? storeItemsResults2;
  // Stores action output result for [Custom Action - getStoreItems] action in Container widget.
  List<StoreItemRow>? storeItemsResultState;
  // Model for ages.
  late StoreScreenFilterButtonComponentModel agesModel;
  // Stores action output result for [Bottom Sheet - StoreFilterAgeBottomSheetComponent] action in ages widget.
  List<String>? ageFilterResult;
  // Stores action output result for [Custom Action - getStoreItems] action in ages widget.
  List<StoreItemRow>? storeItemsResult;
  // Stores action output result for [Custom Action - getStoreItems] action in ages widget.
  List<StoreItemRow>? storeItemsResultA;
  // Model for gender.
  late StoreScreenFilterButtonComponentModel genderModel;
  // Stores action output result for [Bottom Sheet - StoreFilterGenderBottomSheetComponent] action in gender widget.
  String? genderFilterResult;
  // Stores action output result for [Custom Action - getStoreItems] action in gender widget.
  List<StoreItemRow>? storeItemsResult2;
  // Model for constitution.
  late StoreScreenFilterButtonComponentModel constitutionModel;
  // Stores action output result for [Bottom Sheet - StoreFilterConstitutionBottomSheetComponent] action in constitution widget.
  List<String>? constitutionFilterResult;
  // Stores action output result for [Custom Action - getStoreItems] action in constitution widget.
  List<StoreItemRow>? storeItemsResult3;
  // Stores action output result for [Custom Action - getStoreItems] action in constitution widget.
  List<StoreItemRow>? storeItemsResult3A;
  // Model for general_personality_filter.
  late StoreScreenFilterButtonComponentModel generalPersonalityFilterModel;
  // Stores action output result for [Bottom Sheet - StoreFilterGenPersonlity] action in general_personality_filter widget.
  List<String>? genPersonalityResult;
  // Stores action output result for [Custom Action - getStoreItems] action in general_personality_filter widget.
  List<StoreItemRow>? storeItemsGenPersonality;
  // Stores action output result for [Custom Action - getStoreItems] action in general_personality_filter widget.
  List<StoreItemRow>? storeItemsNoGenPersonality;
  // Model for healthConcerns.
  late StoreScreenFilterButtonComponentModel healthConcernsModel;
  // Stores action output result for [Bottom Sheet - StoreFilterTagBottomSheetComponent] action in healthConcerns widget.
  List<String>? tagFilterResult;
  // Stores action output result for [Custom Action - getStoreItems] action in healthConcerns widget.
  List<StoreItemRow>? storeItemsResult4;
  // Stores action output result for [Custom Action - getStoreItems] action in healthConcerns widget.
  List<StoreItemRow>? storeItemsResult4A;

  @override
  void initState(BuildContext context) {
    agesModel =
        createModel(context, () => StoreScreenFilterButtonComponentModel());
    genderModel =
        createModel(context, () => StoreScreenFilterButtonComponentModel());
    constitutionModel =
        createModel(context, () => StoreScreenFilterButtonComponentModel());
    generalPersonalityFilterModel =
        createModel(context, () => StoreScreenFilterButtonComponentModel());
    healthConcernsModel =
        createModel(context, () => StoreScreenFilterButtonComponentModel());
  }

  @override
  void dispose() {
    agesModel.dispose();
    genderModel.dispose();
    constitutionModel.dispose();
    generalPersonalityFilterModel.dispose();
    healthConcernsModel.dispose();
  }
}
