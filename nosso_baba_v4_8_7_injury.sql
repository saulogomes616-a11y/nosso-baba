-- Nosso Baba V4.8.7: reversible availability status for future lineups.
alter table public.players
  add column if not exists is_injured boolean not null default false;

create schema if not exists nosso_baba_private;
revoke all on schema nosso_baba_private from public, anon;
grant usage on schema nosso_baba_private to authenticated;

create or replace function nosso_baba_private.set_my_player_injury(
  p_baba_id uuid,
  p_is_injured boolean
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_player_id uuid;
  v_changed integer;
begin
  if auth.uid() is null then
    raise exception 'Faça login para atualizar sua disponibilidade.';
  end if;
  if p_baba_id is null or p_is_injured is null then
    raise exception 'Informe o Baba e o novo status.';
  end if;

  select bm.player_id into v_player_id
  from public.baba_members bm
  where bm.user_id = auth.uid()
    and bm.baba_id = p_baba_id
    and bm.role in ('owner', 'admin', 'manager', 'member')
    and bm.player_id is not null
  limit 1;

  if v_player_id is null then
    raise exception 'Sua conta não está vinculada a um jogador neste Baba.';
  end if;

  update public.players
     set is_injured = p_is_injured, updated_at = now()
   where id = v_player_id and baba_id = p_baba_id;
  get diagnostics v_changed = row_count;
  if v_changed <> 1 then
    raise exception 'Jogador vinculado não encontrado.';
  end if;
  return p_is_injured;
end;
$$;

revoke all on function nosso_baba_private.set_my_player_injury(uuid, boolean) from public, anon;
grant execute on function nosso_baba_private.set_my_player_injury(uuid, boolean) to authenticated;

create or replace function public.set_my_player_injury(
  p_baba_id uuid,
  p_is_injured boolean
)
returns boolean
language sql
security invoker
set search_path = ''
as $$
  select nosso_baba_private.set_my_player_injury(p_baba_id, p_is_injured);
$$;

revoke all on function public.set_my_player_injury(uuid, boolean) from public, anon;
grant execute on function public.set_my_player_injury(uuid, boolean) to authenticated;
