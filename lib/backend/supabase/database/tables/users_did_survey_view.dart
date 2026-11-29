import '../database.dart';

class UsersDidSurveyViewTable extends SupabaseTable<UsersDidSurveyViewRow> {
  @override
  String get tableName => 'users_did_survey_view';

  @override
  UsersDidSurveyViewRow createRow(Map<String, dynamic> data) =>
      UsersDidSurveyViewRow(data);
}

class UsersDidSurveyViewRow extends SupabaseDataRow {
  UsersDidSurveyViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersDidSurveyViewTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get referrerId => getField<String>('referrer_id');
  set referrerId(String? value) => setField<String>('referrer_id', value);

  String? get referralCode => getField<String>('referral_code');
  set referralCode(String? value) => setField<String>('referral_code', value);

  bool? get didSurvey => getField<bool>('did_survey');
  set didSurvey(bool? value) => setField<bool>('did_survey', value);

  int? get latestResponseId => getField<int>('latest_response_id');
  set latestResponseId(int? value) =>
      setField<int>('latest_response_id', value);

  int? get latestPersonalityId => getField<int>('latest_personality_id');
  set latestPersonalityId(int? value) =>
      setField<int>('latest_personality_id', value);

  String? get imageSvg => getField<String>('image_svg');
  set imageSvg(String? value) => setField<String>('image_svg', value);

  String? get specificPersonalityName =>
      getField<String>('specific_personality_name');
  set specificPersonalityName(String? value) =>
      setField<String>('specific_personality_name', value);
}
