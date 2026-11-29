import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'blank_loading_model.dart';
export 'blank_loading_model.dart';

class BlankLoadingWidget extends StatefulWidget {
  const BlankLoadingWidget({super.key});

  @override
  State<BlankLoadingWidget> createState() => _BlankLoadingWidgetState();
}

class _BlankLoadingWidgetState extends State<BlankLoadingWidget> {
  late BlankLoadingModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BlankLoadingModel());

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
      width: 1.0,
      height: 1.0,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
    );
  }
}
