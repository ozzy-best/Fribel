-- FRIBEL: komplett databas. Kör hela filen EN gång i Supabase (SQL Editor > New query > Run).
-- Går att köra flera gånger utan att något förstörs.

create table if not exists public.incomes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  employer text not null check (char_length(employer) between 1 and 80),
  amount numeric(12,2) not null check (amount > 0),
  paid_date date not null,
  category text default '',
  description text default '',
  created_at timestamptz default now()
);
create table if not exists public.limits (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  year int not null,
  half int not null check (half in (1,2)),
  amount numeric(12,2) not null check (amount >= 0),
  primary key (user_id, year, half)
);
create table if not exists public.pay_employers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 60),
  wage numeric(10,2) not null check (wage >= 0),
  ob1_val numeric(10,2) not null default 0 check (ob1_val >= 0),
  ob1_type text not null default 'kr' check (ob1_type in ('kr','pct')),
  ob1_rules jsonb not null default '[]',
  ob2_val numeric(10,2) not null default 0 check (ob2_val >= 0),
  ob2_type text not null default 'kr' check (ob2_type in ('kr','pct')),
  ob2_rules jsonb not null default '[]',
  vac_pct numeric(5,2) not null default 0 check (vac_pct between 0 and 100),
  vac_mode text not null default 'perhour' check (vac_mode in ('perhour','monthend')),
  created_at timestamptz default now()
);
create table if not exists public.pay_shifts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  employer_id uuid not null references public.pay_employers(id) on delete cascade,
  work_date date not null,
  start_time text not null,
  end_time text not null,
  break_min int not null default 0 check (break_min >= 0),
  created_at timestamptz default now()
);

alter table public.incomes enable row level security;
alter table public.limits enable row level security;
alter table public.pay_employers enable row level security;
alter table public.pay_shifts enable row level security;

drop policy if exists "own incomes" on public.incomes;
create policy "own incomes" on public.incomes for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "own limits" on public.limits;
create policy "own limits" on public.limits for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "own employers" on public.pay_employers;
create policy "own employers" on public.pay_employers for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "own shifts" on public.pay_shifts;
create policy "own shifts" on public.pay_shifts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Radera konto: appen anropar den här funktionen (raderar inloggningen och via cascade all data)
create or replace function public.delete_my_account()
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  delete from auth.users where id = auth.uid();
end; $$;
revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;

-- Realtidssynk mellan enheter (hoppar över tabeller som redan är med)
do $$
declare t text;
begin
  foreach t in array array['incomes','limits','pay_employers','pay_shifts'] loop
    begin
      execute format('alter publication supabase_realtime add table public.%I', t);
    exception when duplicate_object then null;
    end;
  end loop;
end $$;
