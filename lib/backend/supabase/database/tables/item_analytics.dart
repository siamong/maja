import '../database.dart';

class ItemAnalyticsTable extends SupabaseTable<ItemAnalyticsRow> {
  @override
  String get tableName => 'item_analytics';

  @override
  ItemAnalyticsRow createRow(Map<String, dynamic> data) =>
      ItemAnalyticsRow(data);
}

class ItemAnalyticsRow extends SupabaseDataRow {
  ItemAnalyticsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ItemAnalyticsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get storeItemId => getField<String>('store_item_id');
  set storeItemId(String? value) => setField<String>('store_item_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);
}
