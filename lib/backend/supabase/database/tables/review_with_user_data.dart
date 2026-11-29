import '../database.dart';

class ReviewWithUserDataTable extends SupabaseTable<ReviewWithUserDataRow> {
  @override
  String get tableName => 'review_with_user_data';

  @override
  ReviewWithUserDataRow createRow(Map<String, dynamic> data) =>
      ReviewWithUserDataRow(data);
}

class ReviewWithUserDataRow extends SupabaseDataRow {
  ReviewWithUserDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ReviewWithUserDataTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String? get content => getField<String>('content');
  set content(String? value) => setField<String>('content', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get modifiedAt => getField<DateTime>('modified_at');
  set modifiedAt(DateTime? value) => setField<DateTime>('modified_at', value);

  int? get rating => getField<int>('rating');
  set rating(int? value) => setField<int>('rating', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  bool? get isHidden => getField<bool>('is_hidden');
  set isHidden(bool? value) => setField<bool>('is_hidden', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  DateTime? get birthdate => getField<DateTime>('birthdate');
  set birthdate(DateTime? value) => setField<DateTime>('birthdate', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);
}
