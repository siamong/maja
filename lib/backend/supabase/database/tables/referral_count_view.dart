import '../database.dart';

class ReferralCountViewTable extends SupabaseTable<ReferralCountViewRow> {
  @override
  String get tableName => 'referral_count_view';

  @override
  ReferralCountViewRow createRow(Map<String, dynamic> data) =>
      ReferralCountViewRow(data);
}

class ReferralCountViewRow extends SupabaseDataRow {
  ReferralCountViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ReferralCountViewTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get referralCode => getField<String>('referral_code');
  set referralCode(String? value) => setField<String>('referral_code', value);

  int? get referralsCount => getField<int>('referrals_count');
  set referralsCount(int? value) => setField<int>('referrals_count', value);

  int? get withSurveyCount => getField<int>('with_survey_count');
  set withSurveyCount(int? value) => setField<int>('with_survey_count', value);

  int? get noSurveyCount => getField<int>('no_survey_count');
  set noSurveyCount(int? value) => setField<int>('no_survey_count', value);
}
