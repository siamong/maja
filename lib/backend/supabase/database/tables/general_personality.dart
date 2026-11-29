import '../database.dart';

class GeneralPersonalityTable extends SupabaseTable<GeneralPersonalityRow> {
  @override
  String get tableName => 'general_personality';

  @override
  GeneralPersonalityRow createRow(Map<String, dynamic> data) =>
      GeneralPersonalityRow(data);
}

class GeneralPersonalityRow extends SupabaseDataRow {
  GeneralPersonalityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GeneralPersonalityTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get keyFeatures => getField<String>('key_features');
  set keyFeatures(String? value) => setField<String>('key_features', value);

  String? get notes => getField<String>('notes');
  set notes(String? value) => setField<String>('notes', value);
}
