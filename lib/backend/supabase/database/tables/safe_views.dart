import '../database.dart';

// Minimal views that replace direct reads of other members' rows
// (see db/security/001_phase_a_safe_views.sql). They reuse the existing row
// classes because they expose a subset of the same column names.

/// Review authors: id, masked name, approximate birthdate, city.
class ReviewAuthorProfilesTable extends SupabaseTable<UsersRow> {
  @override
  String get tableName => 'review_author_profiles';

  @override
  UsersRow createRow(Map<String, dynamic> data) => UsersRow(data);
}

/// Review authors' latest constitution: user_id, personality name and icon.
class ReviewAuthorPersonalityTable
    extends SupabaseTable<UsersLatestPersonalityRow> {
  @override
  String get tableName => 'review_author_personality';

  @override
  UsersLatestPersonalityRow createRow(Map<String, dynamic> data) =>
      UsersLatestPersonalityRow(data);
}

/// Referral lookups during sign-up: id, referral_code, referrer_id, and the
/// email of the default referrer account only. Logged-in users only.
class ReferralDirectoryTable extends SupabaseTable<UsersRow> {
  @override
  String get tableName => 'referral_directory';

  @override
  UsersRow createRow(Map<String, dynamic> data) => UsersRow(data);
}
