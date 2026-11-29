-- MAJA security, PHASE C: take the `http` extension out of the API.
-- It lives in schema public (owned by supabase_admin), so anyone with the
-- public anon key could call rpc/http_get / http_post and make the database
-- send arbitrary HTTP requests. Revoking EXECUTE as postgres has no effect on
-- supabase_admin's grants, and `http` cannot be relocated with SET SCHEMA, so
-- reinstall it in `extensions`, which the REST API does not expose (Supabase's
-- documented fix for non-relocatable extensions). No stored data lives in it.
-- The notification procedures call http_* unqualified; they keep working as
-- long as `extensions` is on the search_path of the role pg_cron runs as
-- (checked by the dry run before applying).
begin;
drop extension http;
create extension http with schema extensions;
commit;
