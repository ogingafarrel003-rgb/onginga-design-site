-- Run this whole file once in Supabase: SQL Editor > New query > paste > Run.
-- Admin email: change it below if your admin account uses a different email.

create or replace function public.is_admin() returns boolean
language sql stable as $$
  select lower(coalesce(auth.jwt() ->> 'email','')) = lower('ogingafarrel003@gmail.com');
$$;

-- Client requests from the Hire me form
create table if not exists public.inquiries (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 120),
  contact text not null check (char_length(contact) between 3 and 160),
  service text check (char_length(service) <= 80),
  budget text check (char_length(budget) <= 80),
  details text not null check (char_length(details) between 1 and 4000),
  image_path text check (char_length(image_path) <= 200)
);
alter table public.inquiries enable row level security;
drop policy if exists "anyone can send a request" on public.inquiries;
drop policy if exists "admin reads requests" on public.inquiries;
drop policy if exists "admin deletes requests" on public.inquiries;
create policy "anyone can send a request" on public.inquiries for insert to anon, authenticated with check (true);
create policy "admin reads requests" on public.inquiries for select to authenticated using (public.is_admin());
create policy "admin deletes requests" on public.inquiries for delete to authenticated using (public.is_admin());

-- Site settings: which images and backgrounds the admin chose
create table if not exists public.site_config (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.site_config enable row level security;
drop policy if exists "everyone reads settings" on public.site_config;
drop policy if exists "admin writes settings" on public.site_config;
create policy "everyone reads settings" on public.site_config for select to anon, authenticated using (true);
create policy "admin writes settings" on public.site_config for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- Image storage: "site" is public (your project and background images), "requests" is private (client reference images)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values
  ('site','site', true, 10485760, array['image/jpeg','image/png','image/webp','image/gif']),
  ('requests','requests', false, 5242880, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "admin manages site images" on storage.objects;
drop policy if exists "anyone uploads request images" on storage.objects;
drop policy if exists "admin reads request images" on storage.objects;
drop policy if exists "admin deletes request images" on storage.objects;
create policy "admin manages site images" on storage.objects for all to authenticated using (bucket_id = 'site' and public.is_admin()) with check (bucket_id = 'site' and public.is_admin());
create policy "anyone uploads request images" on storage.objects for insert to anon, authenticated with check (bucket_id = 'requests');
create policy "admin reads request images" on storage.objects for select to authenticated using (bucket_id = 'requests' and public.is_admin());
create policy "admin deletes request images" on storage.objects for delete to authenticated using (bucket_id = 'requests' and public.is_admin());
-- Run this once in Supabase: SQL Editor > New query > paste > Run.
-- It makes sure the website is allowed to reach your tables.
grant usage on schema public to anon, authenticated;
grant insert on public.inquiries to anon, authenticated;
grant select, delete on public.inquiries to authenticated;
grant select on public.site_config to anon, authenticated;
grant insert, update, delete on public.site_config to authenticated;
