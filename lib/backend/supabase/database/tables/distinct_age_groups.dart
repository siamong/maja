import '../database.dart';

class DistinctAgeGroupsTable extends SupabaseTable<DistinctAgeGroupsRow> {
  @override
  String get tableName => 'distinct_age_groups';

  @override
  DistinctAgeGroupsRow createRow(Map<String, dynamic> data) =>
      DistinctAgeGroupsRow(data);
}

class DistinctAgeGroupsRow extends SupabaseDataRow {
  DistinctAgeGroupsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DistinctAgeGroupsTable();

  String? get ageGroup => getField<String>('age_group');
  set ageGroup(String? value) => setField<String>('age_group', value);
}
