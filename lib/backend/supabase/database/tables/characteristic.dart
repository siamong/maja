import '../database.dart';

class CharacteristicTable extends SupabaseTable<CharacteristicRow> {
  @override
  String get tableName => 'characteristic';

  @override
  CharacteristicRow createRow(Map<String, dynamic> data) =>
      CharacteristicRow(data);
}

class CharacteristicRow extends SupabaseDataRow {
  CharacteristicRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CharacteristicTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get category => getField<int>('category');
  set category(int? value) => setField<int>('category', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get notes => getField<String>('notes');
  set notes(String? value) => setField<String>('notes', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  List<String> get details => getListField<String>('details');
  set details(List<String>? value) => setListField<String>('details', value);
}
