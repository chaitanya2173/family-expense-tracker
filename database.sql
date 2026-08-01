-- ============================================================
-- Family Expense Tracker — Row Level Security Setup
-- Run this script in the Supabase SQL Editor for the project:
--   https://cekvlmknvokksjtwsmeb.supabase.co
--
-- NOTE: The "Expenses" table already exists in your project
-- with columns: id (uuid PK), date, amount, category, paid_by,
-- note, created_at. This script only enables RLS and creates
-- the sharing policies — it does NOT recreate the table.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Enable Row Level Security on the existing table
-- ------------------------------------------------------------
alter table public."Expenses" enable row level security;

-- ------------------------------------------------------------
-- 2. RLS Policies — SHARED FAMILY DATABASE
--    Any logged-in (authenticated) user may read, insert, and
--    delete rows. Anonymous visitors (anon key without login)
--    are blocked by RLS, so data stays private to family members.
-- ------------------------------------------------------------

-- SELECT: authenticated family members can view all shared expenses
drop policy if exists "Family members can view shared expenses" on public."Expenses";
create policy "Family members can view shared expenses"
  on public."Expenses"
  for select
  to authenticated
  using (true);

-- INSERT: authenticated family members can add expenses
drop policy if exists "Family members can insert expenses" on public."Expenses";
create policy "Family members can insert expenses"
  on public."Expenses"
  for insert
  to authenticated
  with check (true);

-- DELETE: authenticated family members can delete expenses
drop policy if exists "Family members can delete expenses" on public."Expenses";
create policy "Family members can delete expenses"
  on public."Expenses"
  for delete
  to authenticated
  using (true);

-- ------------------------------------------------------------
-- OPTIONAL UPGRADE — per-user private rows
-- If you later want each family member to only see THEIR OWN
-- rows instead of sharing everything, add a user_id column and
-- swap the policies above for the ones below:
--
--   alter table public."Expenses"
--     add column user_id uuid references auth.users (id);
--
--   drop policy "Family members can view shared expenses" on public."Expenses";
--   create policy "Users can view own expenses"
--     on public."Expenses" for select to authenticated
--     using (auth.uid() = user_id);
--
--   drop policy "Family members can insert expenses" on public."Expenses";
--   create policy "Users can insert own expenses"
--     on public."Expenses" for insert to authenticated
--     with check (auth.uid() = user_id);
--
--   drop policy "Family members can delete expenses" on public."Expenses";
--   create policy "Users can delete own expenses"
--     on public."Expenses" for delete to authenticated
--     using (auth.uid() = user_id);
-- ------------------------------------------------------------

