import '../database.dart';

class SpecificPersonalityTable extends SupabaseTable<SpecificPersonalityRow> {
  @override
  String get tableName => 'specific_personality';

  @override
  SpecificPersonalityRow createRow(Map<String, dynamic> data) =>
      SpecificPersonalityRow(data);
}

class SpecificPersonalityRow extends SupabaseDataRow {
  SpecificPersonalityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SpecificPersonalityTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get keyFeatures => getField<String>('key_features');
  set keyFeatures(String? value) => setField<String>('key_features', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get notes => getField<String>('notes');
  set notes(String? value) => setField<String>('notes', value);

  int? get generalPersonality => getField<int>('general_personality');
  set generalPersonality(int? value) =>
      setField<int>('general_personality', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  String? get aOrB => getField<String>('a_or_b');
  set aOrB(String? value) => setField<String>('a_or_b', value);

  String? get cOrD => getField<String>('c_or_d');
  set cOrD(String? value) => setField<String>('c_or_d', value);

  String? get eOrF => getField<String>('e_or_f');
  set eOrF(String? value) => setField<String>('e_or_f', value);

  String? get imageSvg => getField<String>('image_svg');
  set imageSvg(String? value) => setField<String>('image_svg', value);
}
