import '../database.dart';

class SpecificPersonalityResultCountTable
    extends SupabaseTable<SpecificPersonalityResultCountRow> {
  @override
  String get tableName => 'specific_personality_result_count';

  @override
  SpecificPersonalityResultCountRow createRow(Map<String, dynamic> data) =>
      SpecificPersonalityResultCountRow(data);
}

class SpecificPersonalityResultCountRow extends SupabaseDataRow {
  SpecificPersonalityResultCountRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SpecificPersonalityResultCountTable();

  int? get personalityId => getField<int>('personality_id');
  set personalityId(int? value) => setField<int>('personality_id', value);

  int? get responseCount => getField<int>('response_count');
  set responseCount(int? value) => setField<int>('response_count', value);
}
