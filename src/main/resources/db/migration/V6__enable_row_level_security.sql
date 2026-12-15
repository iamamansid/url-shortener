-- V6: enable Row Level Security on all tables (Supabase security advisor fix).
--
-- The app connects directly to Postgres as the table owner, which bypasses
-- RLS, and nothing uses Supabase's public anon/authenticated API. Enabling
-- RLS with no policies therefore denies all public API access to these
-- tables without affecting the app. This codifies the fix applied manually
-- in the Supabase dashboard on 2026-12-15 so a fresh database (or a future
-- table added alongside these) does not re-open the exposure.
--
-- Note: flyway_schema_history is intentionally not listed here; Flyway owns
-- that table. It already has RLS enabled in the Supabase project.

ALTER TABLE app_users    ENABLE ROW LEVEL SECURITY;
ALTER TABLE link_clicks  ENABLE ROW LEVEL SECURITY;
ALTER TABLE page_views   ENABLE ROW LEVEL SECURITY;
ALTER TABLE short_urls   ENABLE ROW LEVEL SECURITY;
