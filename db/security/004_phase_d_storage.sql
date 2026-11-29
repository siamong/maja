-- MAJA security, PHASE D: product image storage.
-- The `product` bucket had "open policy for testing" policies that let anyone
-- (no login) upload, overwrite and delete product images. Keep public read
-- (the bucket is public and the store shows these images); writes: admins only.
-- Requires phase A (public.is_admin()).
begin;
drop policy if exists "open policy for testing 1twuy9b_1" on storage.objects; -- insert
drop policy if exists "open policy for testing 1twuy9b_2" on storage.objects; -- update
drop policy if exists "open policy for testing 1twuy9b_3" on storage.objects; -- delete
-- "open policy for testing 1twuy9b_0" (public read of bucket 'product') stays.

create policy product_admin_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'product' and public.is_admin());
create policy product_admin_update on storage.objects for update to authenticated
  using (bucket_id = 'product' and public.is_admin())
  with check (bucket_id = 'product' and public.is_admin());
create policy product_admin_delete on storage.objects for delete to authenticated
  using (bucket_id = 'product' and public.is_admin());
commit;
