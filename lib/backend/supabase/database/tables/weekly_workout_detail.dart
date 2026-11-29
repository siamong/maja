import '../database.dart';

class WeeklyWorkoutDetailTable extends SupabaseTable<WeeklyWorkoutDetailRow> {
  @override
  String get tableName => 'weekly_workout_detail';

  @override
  WeeklyWorkoutDetailRow createRow(Map<String, dynamic> data) =>
      WeeklyWorkoutDetailRow(data);
}

class WeeklyWorkoutDetailRow extends SupabaseDataRow {
  WeeklyWorkoutDetailRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WeeklyWorkoutDetailTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get workoutPlan => getField<int>('workout_plan');
  set workoutPlan(int? value) => setField<int>('workout_plan', value);

  String? get duration => getField<String>('duration');
  set duration(String? value) => setField<String>('duration', value);

  String? get workout => getField<String>('workout');
  set workout(String? value) => setField<String>('workout', value);

  String? get intensity => getField<String>('intensity');
  set intensity(String? value) => setField<String>('intensity', value);

  List<String> get effects => getListField<String>('effects');
  set effects(List<String>? value) => setListField<String>('effects', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
