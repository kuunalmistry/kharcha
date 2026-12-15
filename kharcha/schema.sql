create table public.tx (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  type text not null check (type in ('expense','income')),
  amount numeric(12,2) not null check (amount > 0),
  category text not null,
  note text default '' check (char_length(note) <= 80),
  date date not null
);
create index on public.tx (user_id, date desc);
alter table public.tx enable row level security;
create policy own on public.tx for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create function public.delete_me() returns void
language sql security definer set search_path = '' as
$$ delete from auth.users where id = auth.uid() $$;
revoke execute on function public.delete_me() from public, anon;
grant execute on function public.delete_me() to authenticated;

-- payment method (run once)
alter table public.tx add column if not exists method text;
