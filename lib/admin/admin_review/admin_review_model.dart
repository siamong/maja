import '/admin/components/review_edit_dialog/review_edit_dialog_widget.dart';
import '/admin/components/review_list_tile/review_list_tile_widget.dart';
import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_nav_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'admin_review_widget.dart' show AdminReviewWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminReviewModel extends FlutterFlowModel<AdminReviewWidget> {
  ///  Local state fields for this page.

  List<String> headers = [
    'Name',
    'Referrer',
    'Email',
    'Phone',
    'City',
    'Region'
  ];
  void addToHeaders(String item) => headers.add(item);
  void removeFromHeaders(String item) => headers.remove(item);
  void removeAtIndexFromHeaders(int index) => headers.removeAt(index);
  void insertAtIndexInHeaders(int index, String item) =>
      headers.insert(index, item);
  void updateHeadersAtIndex(int index, Function(String) updateFn) =>
      headers[index] = updateFn(headers[index]);

  int page = 0;

  List<ReviewWithUserDataRow> reviews = [];
  void addToReviews(ReviewWithUserDataRow item) => reviews.add(item);
  void removeFromReviews(ReviewWithUserDataRow item) => reviews.remove(item);
  void removeAtIndexFromReviews(int index) => reviews.removeAt(index);
  void insertAtIndexInReviews(int index, ReviewWithUserDataRow item) =>
      reviews.insert(index, item);
  void updateReviewsAtIndex(
          int index, Function(ReviewWithUserDataRow) updateFn) =>
      reviews[index] = updateFn(reviews[index]);

  bool showSearch = false;

  int? limit = 30;

  int reviewCount = 0;

  ///  State fields for stateful widgets in this page.

  // Model for sideNav component.
  late SideNavModel sideNavModel;
  // State field(s) for SearchTextField widget.
  FocusNode? searchTextFieldFocusNode;
  TextEditingController? searchTextFieldTextController;
  String? Function(BuildContext, String?)?
      searchTextFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in ReviewListTile widget.
  List<ReviewsRow>? reviewResult;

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
  Future refreshReviews(BuildContext context) async {
    List<ReviewWithUserDataRow>? resultingReviews;
    int? resultingReviewCount;

    await Future.wait([
      Future(() async {
        resultingReviews = await actions.getReviews(
          limit!,
          valueOrDefault<int>(
            (limit!) * page,
            0,
          ),
          searchTextFieldTextController.text,
        );
      }),
      Future(() async {
        resultingReviewCount = await actions.getReviewsCount(
          searchTextFieldTextController.text,
        );
      }),
    ]);
    reviews = resultingReviews!.toList().cast<ReviewWithUserDataRow>();
    reviewCount = resultingReviewCount!;
  }
}
