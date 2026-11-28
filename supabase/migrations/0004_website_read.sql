-- Lets the shop's website read the shared records (run once in Supabase →
-- SQL Editor; running it again is harmless).
--
-- The website's sync reads sync_rows with the service_role key (read only,
-- on the website's own server, never in a browser). Projects with "Grant
-- API access to new tables automatically" switched off don't give
-- service_role access to tables made by 0002_sync_rows.sql, so without
-- this the website gets "permission denied for table sync_rows".

grant select on public.sync_rows to service_role;
