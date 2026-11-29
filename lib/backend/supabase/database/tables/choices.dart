import '../database.dart';

class ChoicesTable extends SupabaseTable<ChoicesRow> {
  @override
  String get tableName => 'choices';

  @override
  ChoicesRow createRow(Map<String, dynamic> data) => ChoicesRow(data);
}

class ChoicesRow extends SupabaseDataRow {
  ChoicesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChoicesTable();

  int get choiceId => getField<int>('choice_id')!;
  set choiceId(int value) => setField<int>('choice_id', value);

  int? get questionId => getField<int>('question_id');
  set questionId(int? value) => setField<int>('question_id', value);

  String get choiceText => getField<String>('choice_text')!;
  set choiceText(String value) => setField<String>('choice_text', value);

  int get points => getField<int>('points')!;
  set points(int value) => setField<int>('points', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get modifiedAt => getField<DateTime>('modified_at');
  set modifiedAt(DateTime? value) => setField<DateTime>('modified_at', value);

  int? get point => getField<int>('point');
  set point(int? value) => setField<int>('point', value);

  String? get letter => getField<String>('letter');
  set letter(String? value) => setField<String>('letter', value);
}
