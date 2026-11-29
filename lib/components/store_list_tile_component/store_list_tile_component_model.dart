import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/blank_loading_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'store_list_tile_component_widget.dart'
    show StoreListTileComponentWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StoreListTileComponentModel
    extends FlutterFlowModel<StoreListTileComponentWidget> {
  /// Query cache managers for this widget.

  final _saveGeneralPersonalityManager =
      FutureRequestManager<List<GeneralPersonalityRow>>();
  Future<List<GeneralPersonalityRow>> saveGeneralPersonality({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<GeneralPersonalityRow>> Function() requestFn,
  }) =>
      _saveGeneralPersonalityManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSaveGeneralPersonalityCache() =>
      _saveGeneralPersonalityManager.clear();
  void clearSaveGeneralPersonalityCacheKey(String? uniqueKey) =>
      _saveGeneralPersonalityManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearSaveGeneralPersonalityCache();
  }
}
