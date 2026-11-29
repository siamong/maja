import '../database.dart';

class DistinctStoreCategoryTable
    extends SupabaseTable<DistinctStoreCategoryRow> {
  @override
  String get tableName => 'distinct_store_category';

  @override
  DistinctStoreCategoryRow createRow(Map<String, dynamic> data) =>
      DistinctStoreCategoryRow(data);
}

class DistinctStoreCategoryRow extends SupabaseDataRow {
  DistinctStoreCategoryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DistinctStoreCategoryTable();

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  int? get priority => getField<int>('priority');
  set priority(int? value) => setField<int>('priority', value);
}
