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

import 'dart:async';

import 'package:rxdart/rxdart.dart';

class PendingTask extends StatefulWidget {
  const PendingTask({
    super.key,
    this.width,
    this.height,
    required this.onTask,
  });

  final double? width;
  final double? height;
  final Future Function() onTask;

  @override
  State<PendingTask> createState() => _PendingTaskState();
}

class _PendingTaskState extends State<PendingTask> {
  StreamSubscription? _taskSubscription;

  @override
  void initState() {
    super.initState();
    _taskSubscription = PendingTaskSingleton().hasTask.listen((hasTask) {
      if (!hasTask) return;
      widget.onTask();
      PendingTaskSingleton().hasTask.add(false);
    });
  }

  @override
  void dispose() {
    _taskSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

// Singleton for pending task
class PendingTaskSingleton {
  static final PendingTaskSingleton _instance =
      PendingTaskSingleton._internal();
  factory PendingTaskSingleton() {
    return _instance;
  }
  PendingTaskSingleton._internal();

  final BehaviorSubject<bool> hasTask = BehaviorSubject<bool>.seeded(false);

  Future<void> performTask() async {
    hasTask.add(true);
  }
}
