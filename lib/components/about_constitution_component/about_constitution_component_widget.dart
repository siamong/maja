import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'about_constitution_component_model.dart';
export 'about_constitution_component_model.dart';

class AboutConstitutionComponentWidget extends StatefulWidget {
  const AboutConstitutionComponentWidget({
    super.key,
    required this.specificPersonality,
  });

  final SpecificPersonalityRow? specificPersonality;

  @override
  State<AboutConstitutionComponentWidget> createState() =>
      _AboutConstitutionComponentWidgetState();
}

class _AboutConstitutionComponentWidgetState
    extends State<AboutConstitutionComponentWidget> {
  late AboutConstitutionComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AboutConstitutionComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(32.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(0.0),
              child: SvgPicture.network(
                valueOrDefault<String>(
                  widget!.specificPersonality?.imageSvg,
                  'https://fbnrwitpeoccobpqkzxw.supabase.co/storage/v1/object/sign/personalities/red_orange.svg?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJwZXJzb25hbGl0aWVzL3JlZF9vcmFuZ2Uuc3ZnIiwiaWF0IjoxNzMyNTIxOTcxLCJleHAiOjUyMzMwMTc5NzF9.HVfLpRVaZVwK0S9UeKEFKPiMpLNEayn0ISJOEGWPnaI&t=2024-11-25T08%3A06%3A11.523Z',
                ),
                width: 80.0,
                height: 80.0,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.specificPersonality?.name,
                  '8체질',
                ),
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      font: GoogleFonts.notoSansKr(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodySmall.fontStyle,
                      ),
                      color: Colors.black,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodySmall.fontStyle,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
