import '../database.dart';

class ResponsesTable extends SupabaseTable<ResponsesRow> {
  @override
  String get tableName => 'responses';

  @override
  ResponsesRow createRow(Map<String, dynamic> data) => ResponsesRow(data);
}

class ResponsesRow extends SupabaseDataRow {
  ResponsesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ResponsesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get user => getField<String>('user');
  set user(String? value) => setField<String>('user', value);

  int? get aPoints => getField<int>('a_points');
  set aPoints(int? value) => setField<int>('a_points', value);

  int? get bPoints => getField<int>('b_points');
  set bPoints(int? value) => setField<int>('b_points', value);

  int? get cPoints => getField<int>('c_points');
  set cPoints(int? value) => setField<int>('c_points', value);

  int? get dPoints => getField<int>('d_points');
  set dPoints(int? value) => setField<int>('d_points', value);

  int? get ePoints => getField<int>('e_points');
  set ePoints(int? value) => setField<int>('e_points', value);

  int? get fPoints => getField<int>('f_points');
  set fPoints(int? value) => setField<int>('f_points', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get personalityId => getField<int>('personality_id');
  set personalityId(int? value) => setField<int>('personality_id', value);
}
