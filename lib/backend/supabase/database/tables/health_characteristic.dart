import '../database.dart';

class HealthCharacteristicTable extends SupabaseTable<HealthCharacteristicRow> {
  @override
  String get tableName => 'health_characteristic';

  @override
  HealthCharacteristicRow createRow(Map<String, dynamic> data) =>
      HealthCharacteristicRow(data);
}

class HealthCharacteristicRow extends SupabaseDataRow {
  HealthCharacteristicRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => HealthCharacteristicTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  String? get details => getField<String>('details');
  set details(String? value) => setField<String>('details', value);

  String? get recomendedTitle => getField<String>('recomended_title');
  set recomendedTitle(String? value) =>
      setField<String>('recomended_title', value);

  String? get recommendedContent => getField<String>('recommended_content');
  set recommendedContent(String? value) =>
      setField<String>('recommended_content', value);

  String? get avoidTitle => getField<String>('avoid_title');
  set avoidTitle(String? value) => setField<String>('avoid_title', value);

  String? get avoidContent => getField<String>('avoid_content');
  set avoidContent(String? value) => setField<String>('avoid_content', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get category => getField<int>('category');
  set category(int? value) => setField<int>('category', value);
}
