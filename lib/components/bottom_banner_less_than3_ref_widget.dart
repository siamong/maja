import '/auth/custom_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'bottom_banner_less_than3_ref_model.dart';
export 'bottom_banner_less_than3_ref_model.dart';

class BottomBannerLessThan3RefWidget extends StatefulWidget {
  const BottomBannerLessThan3RefWidget({super.key});

  @override
  State<BottomBannerLessThan3RefWidget> createState() =>
      _BottomBannerLessThan3RefWidgetState();
}

class _BottomBannerLessThan3RefWidgetState
    extends State<BottomBannerLessThan3RefWidget> {
  late BottomBannerLessThan3RefModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BottomBannerLessThan3RefModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<UserWithReferralsAndSpecificPersonalityRow>>(
      // Skip the query when logged out: an empty user_id is not a valid uuid.
      future: currentUserUid.isEmpty
          ? Future.value(<UserWithReferralsAndSpecificPersonalityRow>[])
          : UserWithReferralsAndSpecificPersonalityTable().querySingleRow(
              queryFn: (q) => q.eq(
                'user_id',
                currentUserUid,
              ),
            ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
          );
        }
        List<UserWithReferralsAndSpecificPersonalityRow>
            containerUserWithReferralsAndSpecificPersonalityRowList =
            snapshot.data!;

        final containerUserWithReferralsAndSpecificPersonalityRow =
            containerUserWithReferralsAndSpecificPersonalityRowList.isNotEmpty
                ? containerUserWithReferralsAndSpecificPersonalityRowList.first
                : null;

        return InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            context.pushNamed(PremiumWidget.routeName);
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFF475260),
              ),
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text(
                    '🎁 프리미엄건강보고서 받기',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.notoSansKr(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).info,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
