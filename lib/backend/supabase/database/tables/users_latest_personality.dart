import '../database.dart';

class UsersLatestPersonalityTable
    extends SupabaseTable<UsersLatestPersonalityRow> {
  @override
  String get tableName => 'users_latest_personality';

  @override
  UsersLatestPersonalityRow createRow(Map<String, dynamic> data) =>
      UsersLatestPersonalityRow(data);
}

class UsersLatestPersonalityRow extends SupabaseDataRow {
  UsersLatestPersonalityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersLatestPersonalityTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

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

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
