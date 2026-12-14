-- Royal21 initial additions: announcements and complete ledger entry types.
-- This file intentionally does NOT perform any rial/toman balance conversion.
-- The fresh schema already defines stake values in rials.

create table if not exists public.admin_announcements (
  id bigint generated always as identity primary key,
  message text not null check (char_length(trim(message)) between 1 and 1000),
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now()
);

alter table public.admin_announcements enable row level security;

drop policy if exists "announcements visible to signed-in users" on public.admin_announcements;
create policy "announcements visible to signed-in users"
  on public.admin_announcements for select to authenticated using (true);

drop policy if exists "admins create announcements" on public.admin_announcements;
create policy "admins create announcements"
  on public.admin_announcements for insert to authenticated
  with check (public.is_admin() and created_by=auth.uid());

drop policy if exists "admins delete announcements" on public.admin_announcements;
create policy "admins delete announcements"
  on public.admin_announcements for delete to authenticated
  using (public.is_admin());

alter table public.wallet_ledger drop constraint if exists wallet_ledger_entry_type_check;
alter table public.wallet_ledger add constraint wallet_ledger_entry_type_check
  check (entry_type in ('admin_credit','admin_debit','game_stake','game_win','game_loss','refund','adjustment'));
