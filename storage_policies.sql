
-- Re-runnable storage policies for portfolio-files bucket.

drop policy if exists "Public can view portfolio files" on storage.objects;
drop policy if exists "Portfolio owner can upload files" on storage.objects;
drop policy if exists "Portfolio owner can update files" on storage.objects;
drop policy if exists "Portfolio owner can delete files" on storage.objects;

create policy "Public can view portfolio files"
on storage.objects
for select
to anon, authenticated
using (bucket_id = 'portfolio-files');

create policy "Portfolio owner can upload files"
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'portfolio-files'
  and auth.uid() = '06c6ecb5-048d-496b-bcfb-11d11731a945'::uuid
);

create policy "Portfolio owner can update files"
on storage.objects
for update
to authenticated
using (
  bucket_id = 'portfolio-files'
  and auth.uid() = '06c6ecb5-048d-496b-bcfb-11d11731a945'::uuid
)
with check (
  bucket_id = 'portfolio-files'
  and auth.uid() = '06c6ecb5-048d-496b-bcfb-11d11731a945'::uuid
);

create policy "Portfolio owner can delete files"
on storage.objects
for delete
to authenticated
using (
  bucket_id = 'portfolio-files'
  and auth.uid() = '06c6ecb5-048d-496b-bcfb-11d11731a945'::uuid
);
