import '../database.dart';

class PointsTable extends SupabaseTable<PointsRow> {
  @override
  String get tableName => 'points';

  @override
  PointsRow createRow(Map<String, dynamic> data) => PointsRow(data);
}

class PointsRow extends SupabaseDataRow {
  PointsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PointsTable();

  int get pointsId => getField<int>('points_id')!;
  set pointsId(int value) => setField<int>('points_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get totalPoints => getField<int>('total_points');
  set totalPoints(int? value) => setField<int>('total_points', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get modifiedAt => getField<DateTime>('modified_at');
  set modifiedAt(DateTime? value) => setField<DateTime>('modified_at', value);
}
