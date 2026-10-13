-- Estrutura para enxertos ao vivo, números de uniforme e localização da arena.
-- Migração já aplicada no projeto Supabase em 2026-10-13.
alter table public.players add column if not exists shirt_number smallint check (shirt_number between 1 and 99);
alter table public.players add column if not exists kit_color text;
create unique index if not exists players_active_shirt_number_per_baba
  on public.players (baba_id, shirt_number)
  where shirt_number is not null and is_active;
alter table public.round_presence add column if not exists guest_vest_number smallint check (guest_vest_number between 1 and 99);
alter table public.match_substitutions alter column player_out_id drop not null;
alter table public.matches add column if not exists home_vest_color text check (home_vest_color in ('green','white'));
alter table public.matches add column if not exists away_vest_color text check (away_vest_color in ('green','white'));
alter table public.babas add column if not exists venue_map_url text;
