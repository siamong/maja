import '../database.dart';

class MealCautionTable extends SupabaseTable<MealCautionRow> {
  @override
  String get tableName => 'meal_caution';

  @override
  MealCautionRow createRow(Map<String, dynamic> data) => MealCautionRow(data);
}

class MealCautionRow extends SupabaseDataRow {
  MealCautionRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MealCautionTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  String? get caution => getField<String>('caution');
  set caution(String? value) => setField<String>('caution', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
