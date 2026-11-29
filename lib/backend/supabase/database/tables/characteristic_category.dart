import '../database.dart';

class CharacteristicCategoryTable
    extends SupabaseTable<CharacteristicCategoryRow> {
  @override
  String get tableName => 'characteristic_category';

  @override
  CharacteristicCategoryRow createRow(Map<String, dynamic> data) =>
      CharacteristicCategoryRow(data);
}

class CharacteristicCategoryRow extends SupabaseDataRow {
  CharacteristicCategoryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CharacteristicCategoryTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get categoryName => getField<String>('category_name');
  set categoryName(String? value) => setField<String>('category_name', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);
}
