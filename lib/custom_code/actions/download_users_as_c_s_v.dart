// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/foundation.dart';
import 'package:file_saver/file_saver.dart';
import 'dart:convert';

Future downloadUsersAsCSV(BuildContext context) async {
  try {
    final supabase = Supabase.instance.client;

    final data = await supabase
        .from('user_with_referrals_and_specific_personality')
        .select()
        .csv();

    final date = DateTime.now().toIso8601String();
    final fileName = 'user_with_referrals_and_specific_personality_$date.csv';

    // Add BOM (Byte Order Mark) for UTF-8
    final bom = [0xEF, 0xBB, 0xBF];
    final encodedData = utf8.encode(data);
    final bytesWithBOM = Uint8List.fromList([...bom, ...encodedData]);

    // Save file using file_saver
    await FileSaver.instance.saveFile(
      name: fileName,
      bytes: bytesWithBOM,
      ext: 'csv',
      mimeType: MimeType.csv,
    );

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('CSV 파일이 성공적으로 다운로드되었습니다.')),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('다운로드 중 오류가 발생했습니다: $e')),
    );
  }
}
