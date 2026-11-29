import '../database.dart';

class CharacteristicDetailsTable
    extends SupabaseTable<CharacteristicDetailsRow> {
  @override
  String get tableName => 'characteristic_details';

  @override
  CharacteristicDetailsRow createRow(Map<String, dynamic> data) =>
      CharacteristicDetailsRow(data);
}

class CharacteristicDetailsRow extends SupabaseDataRow {
  CharacteristicDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CharacteristicDetailsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get characteristic => getField<int>('characteristic');
  set characteristic(int? value) => setField<int>('characteristic', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get detail => getField<String>('detail');
  set detail(String? value) => setField<String>('detail', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);
}
