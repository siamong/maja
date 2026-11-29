// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:fl_chart/fl_chart.dart';

class PersonalityRadarChart extends StatefulWidget {
  const PersonalityRadarChart({
    super.key,
    this.width,
    this.height,
    required this.a,
    required this.b,
    required this.c,
    required this.d,
  });

  final double? width;
  final double? height;
  final int a;
  final int b;
  final int c;
  final int d;

  @override
  State<PersonalityRadarChart> createState() => _PersonalityRadarChartState();
}

class _PersonalityRadarChartState extends State<PersonalityRadarChart> {
  get a => widget.a;
  get b => widget.b;
  get c => widget.c;
  get d => widget.d;
  @override
  Widget build(BuildContext context) {
    final double aPercentage = a / (a + b == 0 ? 1 : a + b) * 100;
    final double bPercentage = b / (a + b == 0 ? 1 : a + b) * 100;
    final double cPercentage = c / (c + d == 0 ? 1 : c + d) * 100;
    final double dPercentage = d / (c + d == 0 ? 1 : c + d) * 100;

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 16.0), // Adjust the margin here
      child: RadarChart(
        RadarChartData(
          radarBorderData: const BorderSide(
            color: Color.fromARGB(255, 229, 230, 231),
            width: 2,
          ),
          tickBorderData: const BorderSide(
            color: Color.fromARGB(255, 229, 230, 231),
            width: 2,
          ),
          gridBorderData: const BorderSide(
            color: Color.fromARGB(255, 229, 230, 231),
            width: 2,
          ),
          ticksTextStyle: FlutterFlowTheme.of(context).labelSmall,
          titleTextStyle: FlutterFlowTheme.of(context).bodyLarge,
          tickCount: 2,
          getTitle: (index, angle) {
            switch (index) {
              case 0:
                return RadarChartTitle(
                    text: '조(燥)\n(${dPercentage.toStringAsFixed(2)}%)');
              case 1:
                return RadarChartTitle(
                    text: '한(寒)\n(${aPercentage.toStringAsFixed(2)}%)');
              case 2:
                return RadarChartTitle(
                    text: '습(濕)\n(${cPercentage.toStringAsFixed(2)}%)');
              case 3:
                return RadarChartTitle(
                    text: '열(熱)\n(${bPercentage.toStringAsFixed(2)}%)');
              default:
                return const RadarChartTitle(text: '');
            }
          },
          dataSets: [
            RadarDataSet(
              dataEntries: const [
                RadarEntry(value: 100),
                RadarEntry(value: 100),
                RadarEntry(value: 100),
                RadarEntry(value: 100),
              ],
              fillColor: Colors.transparent,
              borderColor: const Color.fromARGB(255, 229, 230, 231),
            ),
            RadarDataSet(
              dataEntries: [
                RadarEntry(value: dPercentage),
                RadarEntry(value: aPercentage),
                RadarEntry(value: cPercentage),
                RadarEntry(value: bPercentage),
              ],
              borderColor: const Color.fromARGB(255, 114, 48, 255),
              fillColor: const Color.fromARGB(15, 114, 48, 255),
              borderWidth: 3,
              entryRadius: 0,
            ),
          ],
        ),
      ),
    );
  }
}
