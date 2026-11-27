-- Run this once in Supabase: SQL Editor > New query > paste > Run.
-- It makes sure the website is allowed to reach your tables.
grant usage on schema public to anon, authenticated;
grant insert on public.inquiries to anon, authenticated;
grant select, delete on public.inquiries to authenticated;
grant select on public.site_config to anon, authenticated;
grant insert, update, delete on public.site_config to authenticated;
