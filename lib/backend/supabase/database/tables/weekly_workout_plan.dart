import '../database.dart';

class WeeklyWorkoutPlanTable extends SupabaseTable<WeeklyWorkoutPlanRow> {
  @override
  String get tableName => 'weekly_workout_plan';

  @override
  WeeklyWorkoutPlanRow createRow(Map<String, dynamic> data) =>
      WeeklyWorkoutPlanRow(data);
}

class WeeklyWorkoutPlanRow extends SupabaseDataRow {
  WeeklyWorkoutPlanRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WeeklyWorkoutPlanTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get workout => getField<String>('workout');
  set workout(String? value) => setField<String>('workout', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  String? get day => getField<String>('day');
  set day(String? value) => setField<String>('day', value);
}
