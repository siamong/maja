import '/admin/components/user/user_widget.dart';
import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_nav_widget.dart';
import '/components/user_table_row_component/user_table_row_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'admin_users_widget.dart' show AdminUsersWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminUsersModel extends FlutterFlowModel<AdminUsersWidget> {
  ///  Local state fields for this page.

  List<String> headers = [
    '이름',
    '추천인',
    '추천인 수',
    '전화번호',
    '도시',
    '구역',
    '8체질',
    '등록일',
    '권한'
  ];
  void addToHeaders(String item) => headers.add(item);
  void removeFromHeaders(String item) => headers.remove(item);
  void removeAtIndexFromHeaders(int index) => headers.removeAt(index);
  void insertAtIndexInHeaders(int index, String item) =>
      headers.insert(index, item);
  void updateHeadersAtIndex(int index, Function(String) updateFn) =>
      headers[index] = updateFn(headers[index]);

  List<UserWithReferralsAndSpecificPersonalityRow> userList = [];
  void addToUserList(UserWithReferralsAndSpecificPersonalityRow item) =>
      userList.add(item);
  void removeFromUserList(UserWithReferralsAndSpecificPersonalityRow item) =>
      userList.remove(item);
  void removeAtIndexFromUserList(int index) => userList.removeAt(index);
  void insertAtIndexInUserList(
          int index, UserWithReferralsAndSpecificPersonalityRow item) =>
      userList.insert(index, item);
  void updateUserListAtIndex(int index,
          Function(UserWithReferralsAndSpecificPersonalityRow) updateFn) =>
      userList[index] = updateFn(userList[index]);

  bool showSearch = false;

  int limit = 20;

  int? userCountResult = 0;

  int page = 0;

  DateTime? startAt;

  DateTime? endAt;

  List<int> selectedSpecificPersonality = [];
  void addToSelectedSpecificPersonality(int item) =>
      selectedSpecificPersonality.add(item);
  void removeFromSelectedSpecificPersonality(int item) =>
      selectedSpecificPersonality.remove(item);
  void removeAtIndexFromSelectedSpecificPersonality(int index) =>
      selectedSpecificPersonality.removeAt(index);
  void insertAtIndexInSelectedSpecificPersonality(int index, int item) =>
      selectedSpecificPersonality.insert(index, item);
  void updateSelectedSpecificPersonalityAtIndex(
          int index, Function(int) updateFn) =>
      selectedSpecificPersonality[index] =
          updateFn(selectedSpecificPersonality[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in adminUsers widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? initialUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in adminUsers widget.
  int? initialUserCount;
  // Model for sideNav component.
  late SideNavModel sideNavModel;
  // State field(s) for SearchTextField widget.
  FocusNode? searchTextFieldFocusNode;
  TextEditingController? searchTextFieldTextController;
  String? Function(BuildContext, String?)?
      searchTextFieldTextControllerValidator;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in SearchTextField widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? supabaseUsers2;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in SearchTextField widget.
  int? supabaseUsers2Count;
  DateTime? datePicked1;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in Button widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? startAtUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in Button widget.
  int? startAtUsersCount;
  DateTime? datePicked2;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in Button widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? endAtUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in Button widget.
  int? endAtUsersCount;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in IconButton widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? resetTimeUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in IconButton widget.
  int? resetTimeUsersCount;
  // State field(s) for SortDropDown widget.
  String? sortDropDownValue;
  FormFieldController<String>? sortDropDownValueController;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in SortDropDown widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? sortUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in SortDropDown widget.
  int? sortUsersCount;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in IconButton widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? removePersonalityFilter;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in IconButton widget.
  int? removePersonalityFilterCount;
  // State field(s) for SpecificPersonalityDropDown widget.
  int? specificPersonalityDropDownValue;
  FormFieldController<int>? specificPersonalityDropDownValueController;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in SpecificPersonalityDropDown widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? addPersonalityFilter;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in SpecificPersonalityDropDown widget.
  int? addPersonalityFilterCount;
  // Stores action output result for [Backend Call - Query Rows] action in UserTableRowComponent widget.
  List<UsersRow>? userResult;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in IconButton widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? supabaseUsersIsNextFalse;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in IconButton widget.
  int? prevUserCount;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonality] action in IconButton widget.
  List<UserWithReferralsAndSpecificPersonalityRow>? nextUsers;
  // Stores action output result for [Custom Action - getUsersWithReferralsAndSpecificPersonalityCount] action in IconButton widget.
  int? nextUsersCount;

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
}
