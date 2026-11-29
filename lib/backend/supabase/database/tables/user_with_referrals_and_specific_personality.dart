import '../database.dart';

class UserWithReferralsAndSpecificPersonalityTable
    extends SupabaseTable<UserWithReferralsAndSpecificPersonalityRow> {
  @override
  String get tableName => 'user_with_referrals_and_specific_personality';

  @override
  UserWithReferralsAndSpecificPersonalityRow createRow(
          Map<String, dynamic> data) =>
      UserWithReferralsAndSpecificPersonalityRow(data);
}

class UserWithReferralsAndSpecificPersonalityRow extends SupabaseDataRow {
  UserWithReferralsAndSpecificPersonalityRow(Map<String, dynamic> data)
      : super(data);

  @override
  SupabaseTable get table => UserWithReferralsAndSpecificPersonalityTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

  DateTime? get birthdate => getField<DateTime>('birthdate');
  set birthdate(DateTime? value) => setField<DateTime>('birthdate', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  int? get heightcm => getField<int>('height(cm)');
  set heightcm(int? value) => setField<int>('height(cm)', value);

  int? get weightkg => getField<int>('weight(kg)');
  set weightkg(int? value) => setField<int>('weight(kg)', value);

  bool? get isAdmin => getField<bool>('is_admin');
  set isAdmin(bool? value) => setField<bool>('is_admin', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get referralCode => getField<String>('referral_code');
  set referralCode(String? value) => setField<String>('referral_code', value);

  String? get referrerId => getField<String>('referrer_id');
  set referrerId(String? value) => setField<String>('referrer_id', value);

  String? get region => getField<String>('region');
  set region(String? value) => setField<String>('region', value);

  bool? get skipReferral => getField<bool>('skip_referral');
  set skipReferral(bool? value) => setField<bool>('skip_referral', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get referredUsersCount => getField<int>('referred_users_count');
  set referredUsersCount(int? value) =>
      setField<int>('referred_users_count', value);

  int? get responseId => getField<int>('response_id');
  set responseId(int? value) => setField<int>('response_id', value);

  int? get personalityId => getField<int>('personality_id');
  set personalityId(int? value) => setField<int>('personality_id', value);

  String? get personalityName => getField<String>('personality_name');
  set personalityName(String? value) =>
      setField<String>('personality_name', value);

  String? get imageSvg => getField<String>('image_svg');
  set imageSvg(String? value) => setField<String>('image_svg', value);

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

  DateTime? get responseCreatedAt => getField<DateTime>('response_created_at');
  set responseCreatedAt(DateTime? value) =>
      setField<DateTime>('response_created_at', value);
}
