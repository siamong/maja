import '../database.dart';

class SurveysTable extends SupabaseTable<SurveysRow> {
  @override
  String get tableName => 'surveys';

  @override
  SurveysRow createRow(Map<String, dynamic> data) => SurveysRow(data);
}

class SurveysRow extends SupabaseDataRow {
  SurveysRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SurveysTable();

  int get surveyId => getField<int>('survey_id')!;
  set surveyId(int value) => setField<int>('survey_id', value);

  String get title => getField<String>('title')!;
  set title(String value) => setField<String>('title', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get modifiedAt => getField<DateTime>('modified_at');
  set modifiedAt(DateTime? value) => setField<DateTime>('modified_at', value);

  bool? get isActive => getField<bool>('is_active');
  set isActive(bool? value) => setField<bool>('is_active', value);

  int? get type => getField<int>('type');
  set type(int? value) => setField<int>('type', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  String? get ageGroup => getField<String>('ageGroup');
  set ageGroup(String? value) => setField<String>('ageGroup', value);

  String? get aOrB => getField<String>('a_or_b');
  set aOrB(String? value) => setField<String>('a_or_b', value);

  String? get cOrD => getField<String>('c_or_d');
  set cOrD(String? value) => setField<String>('c_or_d', value);
}
