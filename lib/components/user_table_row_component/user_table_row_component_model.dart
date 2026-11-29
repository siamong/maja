import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/request_manager.dart';

import 'user_table_row_component_widget.dart' show UserTableRowComponentWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserTableRowComponentModel
    extends FlutterFlowModel<UserTableRowComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered = false;

  /// Query cache managers for this widget.

  final _referrerIdManager = FutureRequestManager<List<UsersRow>>();
  Future<List<UsersRow>> referrerId({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<UsersRow>> Function() requestFn,
  }) =>
      _referrerIdManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearReferrerIdCache() => _referrerIdManager.clear();
  void clearReferrerIdCacheKey(String? uniqueKey) =>
      _referrerIdManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearReferrerIdCache();
  }
}
