import '../database.dart';

class HealthCharacteristicCategoryTable
    extends SupabaseTable<HealthCharacteristicCategoryRow> {
  @override
  String get tableName => 'health_characteristic_category';

  @override
  HealthCharacteristicCategoryRow createRow(Map<String, dynamic> data) =>
      HealthCharacteristicCategoryRow(data);
}

class HealthCharacteristicCategoryRow extends SupabaseDataRow {
  HealthCharacteristicCategoryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => HealthCharacteristicCategoryTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
