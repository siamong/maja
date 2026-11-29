import '../database.dart';

class QuestionsTable extends SupabaseTable<QuestionsRow> {
  @override
  String get tableName => 'questions';

  @override
  QuestionsRow createRow(Map<String, dynamic> data) => QuestionsRow(data);
}

class QuestionsRow extends SupabaseDataRow {
  QuestionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => QuestionsTable();

  int get questionId => getField<int>('question_id')!;
  set questionId(int value) => setField<int>('question_id', value);

  int? get surveyId => getField<int>('survey_id');
  set surveyId(int? value) => setField<int>('survey_id', value);

  String get questionText => getField<String>('question_text')!;
  set questionText(String value) => setField<String>('question_text', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get modifiedAt => getField<DateTime>('modified_at');
  set modifiedAt(DateTime? value) => setField<DateTime>('modified_at', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  bool? get isMultipleSelection => getField<bool>('isMultipleSelection');
  set isMultipleSelection(bool? value) =>
      setField<bool>('isMultipleSelection', value);

  int? get order => getField<int>('order');
  set order(int? value) => setField<int>('order', value);

  bool? get isHidden => getField<bool>('is_hidden');
  set isHidden(bool? value) => setField<bool>('is_hidden', value);
}
