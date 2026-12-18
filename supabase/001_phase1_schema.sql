-- =====================================================================
-- OurApp - Phase 1 database schema (DOCUMENTATION COPY)
-- Source: handoff.md section 7.1
--
-- DO NOT RUN THIS FILE AGAINST THE LIVE SUPABASE PROJECT.
-- The live project already has these tables. The two emails below are
-- placeholders, so running this would add fake rows to the allowlist.
-- The REAL emails live only inside Supabase (Table Editor -> allowed_emails).
-- Never write the real emails into any file in this repo.
-- =====================================================================

-- Only these two emails are allowed (write them in lowercase)
create table allowed_emails (email text primary key);
insert into allowed_emails values ('your@gmail.com'), ('her@gmail.com');
alter table allowed_emails enable row level security;

create function public.is_allowed() returns boolean
language sql security definer set search_path = public as $$
  select exists (
    select 1 from allowed_emails
    where email = lower(auth.jwt() ->> 'email')
  );
$$;

create table messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid not null default auth.uid(),
  body text not null,
  created_at timestamptz not null default now()
);
alter table messages enable row level security;

create policy "read" on messages for select using (public.is_allowed());
create policy "send" on messages for insert
  with check (public.is_allowed() and sender_id = auth.uid());

alter publication supabase_realtime add table messages;
