-- Mi Bank de Apuestas · retiradas y depósitos
-- Pégalo en Supabase → SQL Editor → New query → Run.
-- Se puede ejecutar más de una vez sin romper nada. No toca tus apuestas.

create table if not exists public.movements (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  kind        text not null check (kind in ('retirada', 'deposito')),
  amount      numeric(12,2) not null check (amount > 0),
  mov_date    date not null default current_date,
  note        text not null default '' check (char_length(note) <= 60),
  created_at  timestamptz not null default now()
);

create index if not exists movements_user_date_idx
  on public.movements (user_id, mov_date, created_at);

alter table public.movements enable row level security;

drop policy if exists "movements: solo el dueño" on public.movements;
create policy "movements: solo el dueño" on public.movements
  for all to authenticated
  using      ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.movements from anon;
grant select, insert, update, delete on public.movements to authenticated;
grant all on public.movements to service_role;  -- lo usa el informe mensual
