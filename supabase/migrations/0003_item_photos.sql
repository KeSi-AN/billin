-- Product photos (run once in Supabase → SQL Editor; running it again is
-- harmless).
--
-- A public bucket, so the website can show photos by their link. Files go
-- under the shop's id (<shop id>/<random>.jpg); only members of that shop
-- may add or remove them. The app shrinks photos to about 200 KB before
-- uploading, and the bucket refuses anything over 2 MB or that isn't a
-- picture, which keeps the free 1 GB plenty.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'item-photos',
  'item-photos',
  true,
  2097152,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
  set public = true,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "item photos: members add" on storage.objects;
create policy "item photos: members add" on storage.objects
  for insert to authenticated
  with check (
    bucket_id = 'item-photos'
    and public.is_member(((storage.foldername(name))[1])::uuid)
  );

drop policy if exists "item photos: members remove" on storage.objects;
create policy "item photos: members remove" on storage.objects
  for delete to authenticated
  using (
    bucket_id = 'item-photos'
    and public.is_member(((storage.foldername(name))[1])::uuid)
  );
