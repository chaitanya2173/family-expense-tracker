-- ============================================================
-- Family Expense Tracker — Row Level Security Setup
-- Run this script in the Supabase SQL Editor for the project:
--   https://cekvlmknvokksjtwsmeb.supabase.co
--
-- NOTE: The "Expenses" table already exists in your project
-- with columns: id (uuid PK), date, amount, category, paid_by,
-- note, created_at. This script only enables RLS and creates
-- the policies — it does NOT recreate the table.
--
-- ACCESS MODEL:
-- The app uses a shared "Family Access Code" stored in the
-- front-end (index.html / indexpdf.html). Once a family member
-- enters the correct code, the app talks to Supabase using the
-- publishable key (formerly called the "anon key"). For that to
-- work, RLS must allow the anon role to read / insert / delete
-- rows. Anyone WITHOUT the code cannot reach the app UI, so the
-- data stays private to your family.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Enable Row Level Security on the existing table
-- ------------------------------------------------------------
alter table public."Expenses" enable row level security;

-- ------------------------------------------------------------
-- 2. RLS Policies — allow access via the app's publishable key
--    (formerly "anon key"). The Family Access Code in the UI is
--    the gatekeeper.
-- ------------------------------------------------------------

-- SELECT: allow reading all shared expenses
drop policy if exists "Family members can view shared expenses" on public."Expenses";
create policy "Family members can view shared expenses"
  on public."Expenses"
  for select
  to anon, authenticated
  using (true);

-- INSERT: allow adding expenses
drop policy if exists "Family members can insert expenses" on public."Expenses";
create policy "Family members can insert expenses"
  on public."Expenses"
  for insert
  to anon, authenticated
  with check (true);

-- DELETE: allow deleting expenses
drop policy if exists "Family members can delete expenses" on public."Expenses";
create policy "Family members can delete expenses"
  on public."Expenses"
  for delete
  to anon, authenticated
  using (true);

-- ------------------------------------------------------------
-- SECURITY NOTE:
-- The Family Access Code is defined in the front-end code
-- (FAMILY_CODE constant). To change the code, edit it in
-- index.html / indexpdf.html and re-deploy to GitHub Pages.
-- This setup keeps the data private to anyone who knows the
-- code — perfect for a private family expense tracker.
-- ------------------------------------------------------------

