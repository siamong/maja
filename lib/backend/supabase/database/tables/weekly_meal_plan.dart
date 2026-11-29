import '../database.dart';

class WeeklyMealPlanTable extends SupabaseTable<WeeklyMealPlanRow> {
  @override
  String get tableName => 'weekly_meal_plan';

  @override
  WeeklyMealPlanRow createRow(Map<String, dynamic> data) =>
      WeeklyMealPlanRow(data);
}

class WeeklyMealPlanRow extends SupabaseDataRow {
  WeeklyMealPlanRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WeeklyMealPlanTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  String? get day => getField<String>('day');
  set day(String? value) => setField<String>('day', value);

  String? get period => getField<String>('period');
  set period(String? value) => setField<String>('period', value);

  String? get meal => getField<String>('meal');
  set meal(String? value) => setField<String>('meal', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
