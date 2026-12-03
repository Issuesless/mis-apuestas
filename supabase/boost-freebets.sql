-- Mi Bank de Apuestas · Boost y Free Bets
-- Pégalo en Supabase → SQL Editor → New query → Run.
-- Se puede ejecutar más de una vez sin romper nada. No toca tus apuestas.

alter table public.bets
  add column if not exists boost numeric(12,2) not null default 0 check (boost >= 0),
  add column if not exists free  boolean       not null default false;
