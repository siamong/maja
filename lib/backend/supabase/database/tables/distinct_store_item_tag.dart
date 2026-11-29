import '../database.dart';

class DistinctStoreItemTagTable extends SupabaseTable<DistinctStoreItemTagRow> {
  @override
  String get tableName => 'distinct_store_item_tag';

  @override
  DistinctStoreItemTagRow createRow(Map<String, dynamic> data) =>
      DistinctStoreItemTagRow(data);
}

class DistinctStoreItemTagRow extends SupabaseDataRow {
  DistinctStoreItemTagRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DistinctStoreItemTagTable();

  String? get tag => getField<String>('tag');
  set tag(String? value) => setField<String>('tag', value);
}
