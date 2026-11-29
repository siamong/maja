import '../database.dart';

class StoreItemWithNumOfClicksTable
    extends SupabaseTable<StoreItemWithNumOfClicksRow> {
  @override
  String get tableName => 'store_item_with_num_of_clicks';

  @override
  StoreItemWithNumOfClicksRow createRow(Map<String, dynamic> data) =>
      StoreItemWithNumOfClicksRow(data);
}

class StoreItemWithNumOfClicksRow extends SupabaseDataRow {
  StoreItemWithNumOfClicksRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => StoreItemWithNumOfClicksTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  List<String> get ageGroup => getListField<String>('age_group');
  set ageGroup(List<String>? value) => setListField<String>('age_group', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  List<String> get tags => getListField<String>('tags');
  set tags(List<String>? value) => setListField<String>('tags', value);

  double? get krwPrice => getField<double>('krw_price');
  set krwPrice(double? value) => setField<double>('krw_price', value);

  String? get thumbnail => getField<String>('thumbnail');
  set thumbnail(String? value) => setField<String>('thumbnail', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  List<int> get specificPersonalityIds =>
      getListField<int>('specific_personality_ids');
  set specificPersonalityIds(List<int>? value) =>
      setListField<int>('specific_personality_ids', value);

  String? get details => getField<String>('details');
  set details(String? value) => setField<String>('details', value);

  List<String> get moreImages => getListField<String>('more_images');
  set moreImages(List<String>? value) =>
      setListField<String>('more_images', value);

  List<int> get generalPersonalityIds =>
      getListField<int>('general_personality_ids');
  set generalPersonalityIds(List<int>? value) =>
      setListField<int>('general_personality_ids', value);

  String? get storeLink => getField<String>('store_link');
  set storeLink(String? value) => setField<String>('store_link', value);

  List<String> get categories => getListField<String>('categories');
  set categories(List<String>? value) =>
      setListField<String>('categories', value);

  bool? get isHidden => getField<bool>('is_hidden');
  set isHidden(bool? value) => setField<bool>('is_hidden', value);

  int? get numberOfClicks => getField<int>('number_of_clicks');
  set numberOfClicks(int? value) => setField<int>('number_of_clicks', value);
}
