import '../database.dart';

class PremiumKeyFeatureDetailsTable
    extends SupabaseTable<PremiumKeyFeatureDetailsRow> {
  @override
  String get tableName => 'premium_key_feature_details';

  @override
  PremiumKeyFeatureDetailsRow createRow(Map<String, dynamic> data) =>
      PremiumKeyFeatureDetailsRow(data);
}

class PremiumKeyFeatureDetailsRow extends SupabaseDataRow {
  PremiumKeyFeatureDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PremiumKeyFeatureDetailsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get detail => getField<String>('detail');
  set detail(String? value) => setField<String>('detail', value);

  int? get specificPersonality => getField<int>('specific_personality');
  set specificPersonality(int? value) =>
      setField<int>('specific_personality', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
