import '../database.dart';

class StoreCategoryPriorityTable
    extends SupabaseTable<StoreCategoryPriorityRow> {
  @override
  String get tableName => 'store_category_priority';

  @override
  StoreCategoryPriorityRow createRow(Map<String, dynamic> data) =>
      StoreCategoryPriorityRow(data);
}

class StoreCategoryPriorityRow extends SupabaseDataRow {
  StoreCategoryPriorityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => StoreCategoryPriorityTable();

  String get category => getField<String>('category')!;
  set category(String value) => setField<String>('category', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get priority => getField<int>('priority');
  set priority(int? value) => setField<int>('priority', value);
}
