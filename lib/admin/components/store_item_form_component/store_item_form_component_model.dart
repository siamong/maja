import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_autocomplete_options_list.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'store_item_form_component_widget.dart'
    show StoreItemFormComponentWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreItemFormComponentModel
    extends FlutterFlowModel<StoreItemFormComponentWidget> {
  ///  Local state fields for this component.

  List<String> ageGroups = [];
  void addToAgeGroups(String item) => ageGroups.add(item);
  void removeFromAgeGroups(String item) => ageGroups.remove(item);
  void removeAtIndexFromAgeGroups(int index) => ageGroups.removeAt(index);
  void insertAtIndexInAgeGroups(int index, String item) =>
      ageGroups.insert(index, item);
  void updateAgeGroupsAtIndex(int index, Function(String) updateFn) =>
      ageGroups[index] = updateFn(ageGroups[index]);

  List<int> specificPersonalities = [];
  void addToSpecificPersonalities(int item) => specificPersonalities.add(item);
  void removeFromSpecificPersonalities(int item) =>
      specificPersonalities.remove(item);
  void removeAtIndexFromSpecificPersonalities(int index) =>
      specificPersonalities.removeAt(index);
  void insertAtIndexInSpecificPersonalities(int index, int item) =>
      specificPersonalities.insert(index, item);
  void updateSpecificPersonalitiesAtIndex(int index, Function(int) updateFn) =>
      specificPersonalities[index] = updateFn(specificPersonalities[index]);

  List<String> tags = [];
  void addToTags(String item) => tags.add(item);
  void removeFromTags(String item) => tags.remove(item);
  void removeAtIndexFromTags(int index) => tags.removeAt(index);
  void insertAtIndexInTags(int index, String item) => tags.insert(index, item);
  void updateTagsAtIndex(int index, Function(String) updateFn) =>
      tags[index] = updateFn(tags[index]);

  String? genderSelected;

  String? imageUrl;

  List<String> moreImages = [];
  void addToMoreImages(String item) => moreImages.add(item);
  void removeFromMoreImages(String item) => moreImages.remove(item);
  void removeAtIndexFromMoreImages(int index) => moreImages.removeAt(index);
  void insertAtIndexInMoreImages(int index, String item) =>
      moreImages.insert(index, item);
  void updateMoreImagesAtIndex(int index, Function(String) updateFn) =>
      moreImages[index] = updateFn(moreImages[index]);

  List<String> ageGroupsChoices = [
    '‎ 10 이하',
    '10대',
    '20대',
    '30대',
    '40대',
    '50대',
    '60대',
    '70대'
  ];
  void addToAgeGroupsChoices(String item) => ageGroupsChoices.add(item);
  void removeFromAgeGroupsChoices(String item) => ageGroupsChoices.remove(item);
  void removeAtIndexFromAgeGroupsChoices(int index) =>
      ageGroupsChoices.removeAt(index);
  void insertAtIndexInAgeGroupsChoices(int index, String item) =>
      ageGroupsChoices.insert(index, item);
  void updateAgeGroupsChoicesAtIndex(int index, Function(String) updateFn) =>
      ageGroupsChoices[index] = updateFn(ageGroupsChoices[index]);

  List<int> generalPersonalities = [];
  void addToGeneralPersonalities(int item) => generalPersonalities.add(item);
  void removeFromGeneralPersonalities(int item) =>
      generalPersonalities.remove(item);
  void removeAtIndexFromGeneralPersonalities(int index) =>
      generalPersonalities.removeAt(index);
  void insertAtIndexInGeneralPersonalities(int index, int item) =>
      generalPersonalities.insert(index, item);
  void updateGeneralPersonalitiesAtIndex(int index, Function(int) updateFn) =>
      generalPersonalities[index] = updateFn(generalPersonalities[index]);

  List<String> autoCompleteCategories = [];
  void addToAutoCompleteCategories(String item) =>
      autoCompleteCategories.add(item);
  void removeFromAutoCompleteCategories(String item) =>
      autoCompleteCategories.remove(item);
  void removeAtIndexFromAutoCompleteCategories(int index) =>
      autoCompleteCategories.removeAt(index);
  void insertAtIndexInAutoCompleteCategories(int index, String item) =>
      autoCompleteCategories.insert(index, item);
  void updateAutoCompleteCategoriesAtIndex(
          int index, Function(String) updateFn) =>
      autoCompleteCategories[index] = updateFn(autoCompleteCategories[index]);

  List<String> addedCategories = [];
  void addToAddedCategories(String item) => addedCategories.add(item);
  void removeFromAddedCategories(String item) => addedCategories.remove(item);
  void removeAtIndexFromAddedCategories(int index) =>
      addedCategories.removeAt(index);
  void insertAtIndexInAddedCategories(int index, String item) =>
      addedCategories.insert(index, item);
  void updateAddedCategoriesAtIndex(int index, Function(String) updateFn) =>
      addedCategories[index] = updateFn(addedCategories[index]);

  List<String> newCategories = [];
  void addToNewCategories(String item) => newCategories.add(item);
  void removeFromNewCategories(String item) => newCategories.remove(item);
  void removeAtIndexFromNewCategories(int index) =>
      newCategories.removeAt(index);
  void insertAtIndexInNewCategories(int index, String item) =>
      newCategories.insert(index, item);
  void updateNewCategoriesAtIndex(int index, Function(String) updateFn) =>
      newCategories[index] = updateFn(newCategories[index]);

  int loop = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for ProductNameField widget.
  FocusNode? productNameFieldFocusNode;
  TextEditingController? productNameFieldTextController;
  String? Function(BuildContext, String?)?
      productNameFieldTextControllerValidator;
  String? _productNameFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  bool isDataUploading_uploadDataReplaceCreate = false;
  FFUploadedFile uploadedLocalFile_uploadDataReplaceCreate =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataReplaceCreate = '';

  bool isDataUploading_uploadDataThumbnail = false;
  FFUploadedFile uploadedLocalFile_uploadDataThumbnail =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataThumbnail = '';

  bool isDataUploading_uploadDataMoreImage = false;
  FFUploadedFile uploadedLocalFile_uploadDataMoreImage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataMoreImage = '';

  // State field(s) for store_link widget.
  FocusNode? storeLinkFocusNode;
  TextEditingController? storeLinkTextController;
  String? Function(BuildContext, String?)? storeLinkTextControllerValidator;
  // State field(s) for DescriptionField widget.
  FocusNode? descriptionFieldFocusNode;
  TextEditingController? descriptionFieldTextController;
  String? Function(BuildContext, String?)?
      descriptionFieldTextControllerValidator;
  // State field(s) for AgeDropDown widget.
  String? ageDropDownValue;
  FormFieldController<String>? ageDropDownValueController;
  // State field(s) for GenderDropDown widget.
  String? genderDropDownValue;
  FormFieldController<String>? genderDropDownValueController;
  // State field(s) for SpecificPersonalityDropDown widget.
  int? specificPersonalityDropDownValue;
  FormFieldController<int>? specificPersonalityDropDownValueController;
  // State field(s) for GeneralPersonalityDropDown widget.
  int? generalPersonalityDropDownValue;
  FormFieldController<int>? generalPersonalityDropDownValueController;
  // State field(s) for DropDown_Category widget.
  String? dropDownCategoryValue;
  FormFieldController<String>? dropDownCategoryValueController;
  // State field(s) for CategoryTextField widget.
  final categoryTextFieldKey = GlobalKey();
  FocusNode? categoryTextFieldFocusNode;
  TextEditingController? categoryTextFieldTextController;
  String? categoryTextFieldSelectedOption;
  String? Function(BuildContext, String?)?
      categoryTextFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in CategoryTextField widget.
  List<DistinctStoreCategoryRow>? storeCategoryLike;
  // State field(s) for TagField widget.
  FocusNode? tagFieldFocusNode;
  TextEditingController? tagFieldTextController;
  String? Function(BuildContext, String?)? tagFieldTextControllerValidator;
  String? _tagFieldTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for PriceField widget.
  FocusNode? priceFieldFocusNode;
  TextEditingController? priceFieldTextController;
  String? Function(BuildContext, String?)? priceFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    productNameFieldTextControllerValidator =
        _productNameFieldTextControllerValidator;
    tagFieldTextControllerValidator = _tagFieldTextControllerValidator;
  }

  @override
  void dispose() {
    productNameFieldFocusNode?.dispose();
    productNameFieldTextController?.dispose();

    storeLinkFocusNode?.dispose();
    storeLinkTextController?.dispose();

    descriptionFieldFocusNode?.dispose();
    descriptionFieldTextController?.dispose();

    categoryTextFieldFocusNode?.dispose();

    tagFieldFocusNode?.dispose();
    tagFieldTextController?.dispose();

    priceFieldFocusNode?.dispose();
    priceFieldTextController?.dispose();
  }
}
