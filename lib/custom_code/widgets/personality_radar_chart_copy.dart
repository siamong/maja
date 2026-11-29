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

class PersonalityRadarChartCopy extends StatefulWidget {
  const PersonalityRadarChartCopy({
    super.key,
    this.width,
    this.height,
    required this.a,
    required this.b,
    required this.c,
    required this.d,
    required this.e,
    required this.f,
  });

  final double? width;
  final double? height;
  final int a;
  final int b;
  final int c;
  final int d;
  final int e;
  final int f;

  @override
  State<PersonalityRadarChartCopy> createState() =>
      _PersonalityRadarChartCopyState();
}

class _PersonalityRadarChartCopyState extends State<PersonalityRadarChartCopy> {
  get a => widget.a;
  get b => widget.b;
  get c => widget.c;
  get d => widget.d;
  get e => widget.e;
  get f => widget.f;

  @override
  Widget build(BuildContext context) {
    final double aPercentage = a / (a + b == 0 ? 1 : a + b) * 100;
    final double bPercentage = b / (a + b == 0 ? 1 : a + b) * 100;
    final double cPercentage = c / (c + d == 0 ? 1 : c + d) * 100;
    final double dPercentage = d / (c + d == 0 ? 1 : c + d) * 100;
    final double ePercentage = e / (e + f == 0 ? 1 : e + f) * 100;
    final double fPercentage = f / (e + f == 0 ? 1 : e + f) * 100;
    return RadarChart(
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
          String eTitle = 'E';
          String fTitle = 'F';

          if (aPercentage > bPercentage && cPercentage > dPercentage) {
            eTitle = "습소음인";
            fTitle = "한태음인";
          } else if (aPercentage > bPercentage && cPercentage < dPercentage) {
            eTitle = "한태양인";
            fTitle = "조소음인";
          } else if (aPercentage < bPercentage && cPercentage > dPercentage) {
            eTitle = "열태음인";
            fTitle = "습소양인";
          } else if (aPercentage < bPercentage && cPercentage < dPercentage) {
            eTitle = "조소양인";
            fTitle = "열태양인";
          }

          switch (index) {
            // A: 한(寒)
            // B: 열(熱)
            // C: 습(濕)
            // D: 조(燥)
            // #1 (열조BD 분면, 조소양인과 열태양인)
            // #2 (한조AD 분면, 한태양인 조소음인
            // #3 (한습AC 분면, 습소음인 한태음인)
            // #4 (열습BC 분면, 열태음인 습소양인)
            case 0:
              // A
              return RadarChartTitle(
                  text: '한(寒)\n(${aPercentage.toStringAsFixed(2)}%)');
            case 1:
              // B

              return RadarChartTitle(
                  text: '$eTitle\n(${ePercentage.toStringAsFixed(2)}%)');
            case 2:
              // C
              return RadarChartTitle(
                  text: '$fTitle\n(${fPercentage.toStringAsFixed(2)}%)');
            case 3:
              // D
              return RadarChartTitle(
                  text: '조(燥)\n(${dPercentage.toStringAsFixed(2)}%)');
            case 4:
              // 한조(AC) 분면, 한태양인 vs 조소음인
              // 한습(AD) 분면, 한태음인 vs 습소음인
              // 열조(BC) 분면, 열태양인 vs 조소양인
              // 열습(BD) 분면, 열태음인 vs 습소양인
              return RadarChartTitle(
                  text: '습(濕)\n(${cPercentage.toStringAsFixed(2)}%)');
            case 5:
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
              RadarEntry(value: 100),
              RadarEntry(value: 100),
            ],
            fillColor: Colors.transparent,
            borderColor: const Color.fromARGB(255, 229, 230, 231),
          ),
          RadarDataSet(
            dataEntries: [
              RadarEntry(value: aPercentage),
              RadarEntry(value: ePercentage),
              RadarEntry(value: fPercentage),
              RadarEntry(value: dPercentage),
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
    );
  }
}
