import '../database.dart';

class SpecificPersonalityPremiumTable
    extends SupabaseTable<SpecificPersonalityPremiumRow> {
  @override
  String get tableName => 'specific_personality_premium';

  @override
  SpecificPersonalityPremiumRow createRow(Map<String, dynamic> data) =>
      SpecificPersonalityPremiumRow(data);
}

class SpecificPersonalityPremiumRow extends SupabaseDataRow {
  SpecificPersonalityPremiumRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SpecificPersonalityPremiumTable();

  int get specificPersonalityId => getField<int>('specific_personality_id')!;
  set specificPersonalityId(int value) =>
      setField<int>('specific_personality_id', value);

  String? get keyFeatures => getField<String>('key_features');
  set keyFeatures(String? value) => setField<String>('key_features', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get notes => getField<String>('notes');
  set notes(String? value) => setField<String>('notes', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  String? get healthIssues => getField<String>('health_issues');
  set healthIssues(String? value) => setField<String>('health_issues', value);
}
