-- Run this once in Supabase: SQL Editor -> paste -> Run.
-- WARNING: it deletes the old books table (your test books), then makes a new one with logins.

drop table if exists books cascade;
drop function if exists set_taken(bigint, text, boolean);

create table books (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  owner_name text,
  title text not null,
  course text not null,
  cond text not null,
  type text not null check (type in ('Sell','Swap','Donate')),
  price int,
  contact text not null,
  taken boolean not null default false,
  created_at timestamptz not null default now()
);

alter table books enable row level security;

-- Everyone can look at the list
create policy "read books" on books for select to anon, authenticated using (true);
-- Only logged-in users can add, and only as themselves
create policy "add books" on books for insert to authenticated with check (user_id = auth.uid());
-- Only the owner can change or delete their own book
create policy "update own books" on books for update to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "delete own books" on books for delete to authenticated using (user_id = auth.uid());

revoke all on books from anon, authenticated;
-- Visitors cannot see the contact column. Logged-in users can.
grant select (id, user_id, owner_name, title, course, cond, type, price, taken, created_at) on books to anon;
grant select on books to authenticated;
grant insert (owner_name, title, course, cond, type, price, contact) on books to authenticated;
grant update (taken) on books to authenticated;
grant delete on books to authenticated;
