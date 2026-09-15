begin;

-- NOSSO BABA V4.1.0 — acesso de integrantes em modo consulta

-- 1) Novo vínculo opcional entre conta e jogador.
alter table public.baba_members
  add column if not exists player_id uuid null references public.players(id) on delete set null;

-- 2) Permite os três papéis: dono, administrador e integrante.
do $$
declare
  c record;
begin
  for c in
    select conname
    from pg_constraint
    where conrelid = 'public.baba_members'::regclass
      and contype = 'c'
      and pg_get_constraintdef(oid) ilike '%role%'
  loop
    execute format('alter table public.baba_members drop constraint %I', c.conname);
  end loop;
end $$;

alter table public.baba_members
  add constraint baba_members_role_check
  check (role in ('owner','admin','member'));

create unique index if not exists baba_members_one_account_per_player
  on public.baba_members (baba_id, player_id)
  where player_id is not null;

-- 3) Funções centrais de permissão.
create or replace function public.is_baba_member(target_baba uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select
    exists (
      select 1 from public.babas b
      where b.id = target_baba and b.owner_id = auth.uid()
    )
    or exists (
      select 1 from public.baba_members bm
      where bm.baba_id = target_baba
        and bm.user_id = auth.uid()
        and bm.role in ('owner','admin','member')
    );
$$;

create or replace function public.is_baba_admin(target_baba uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select
    exists (
      select 1 from public.babas b
      where b.id = target_baba and b.owner_id = auth.uid()
    )
    or exists (
      select 1 from public.baba_members bm
      where bm.baba_id = target_baba
        and bm.user_id = auth.uid()
        and bm.role in ('owner','admin')
    );
$$;

create or replace function public.is_baba_owner(target_baba uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.babas b
    where b.id = target_baba and b.owner_id = auth.uid()
  );
$$;

revoke all on function public.is_baba_member(uuid) from public;
revoke all on function public.is_baba_admin(uuid) from public;
revoke all on function public.is_baba_owner(uuid) from public;
grant execute on function public.is_baba_member(uuid) to authenticated;
grant execute on function public.is_baba_admin(uuid) to authenticated;
grant execute on function public.is_baba_owner(uuid) to authenticated;

-- Mantém a leitura dos vínculos disponível apenas para quem pertence ao Baba.
drop policy if exists "members can view baba members" on public.baba_members;
create policy "members can view baba members"
on public.baba_members
for select
to authenticated
using (public.is_baba_member(baba_id));

-- Alterações de acesso continuam somente via RPC segura.
drop policy if exists "admins manage baba members" on public.baba_members;

-- 4) Lista de pessoas com acesso. Apenas dono/admin vê e-mails e gerenciamento.
create or replace function public.get_baba_access(target_baba uuid)
returns table (
  user_id uuid,
  email text,
  display_name text,
  role text,
  player_id uuid,
  player_name text,
  created_at timestamptz
)
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_baba_admin(target_baba) then
    raise exception 'Você não tem permissão para gerenciar os acessos deste baba.';
  end if;

  return query
  select
    bm.user_id,
    u.email::text,
    coalesce(nullif(u.raw_user_meta_data->>'name',''), u.email)::text,
    bm.role,
    bm.player_id,
    p.name::text,
    bm.created_at
  from public.baba_members bm
  join auth.users u on u.id = bm.user_id
  left join public.players p on p.id = bm.player_id
  where bm.baba_id = target_baba
  order by case bm.role when 'owner' then 0 when 'admin' then 1 else 2 end,
           lower(coalesce(p.name, u.email));
end;
$$;

revoke all on function public.get_baba_access(uuid) from public;
grant execute on function public.get_baba_access(uuid) to authenticated;

-- 5) Adiciona conta existente como integrante ou administrador.
create or replace function public.upsert_baba_access_by_email(
  target_baba uuid,
  target_email text,
  target_role text,
  target_player uuid default null
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  target_user uuid;
  existing_link uuid;
begin
  if not public.is_baba_owner(target_baba) then
    raise exception 'Somente o dono pode adicionar ou alterar acessos.';
  end if;

  if target_role not in ('member','admin') then
    raise exception 'Permissão inválida.';
  end if;

  select id into target_user
  from auth.users
  where lower(email) = lower(trim(target_email))
    and email_confirmed_at is not null
  limit 1;

  if target_user is null then
    raise exception 'Nenhuma conta confirmada foi encontrada com esse e-mail.';
  end if;

  if target_user = auth.uid() then
    raise exception 'Sua conta já é a dona deste baba.';
  end if;

  if target_player is not null then
    if not exists (
      select 1 from public.players p
      where p.id = target_player and p.baba_id = target_baba
    ) then
      raise exception 'O jogador selecionado não pertence a este baba.';
    end if;

    select bm.user_id into existing_link
    from public.baba_members bm
    where bm.baba_id = target_baba
      and bm.player_id = target_player
      and bm.user_id <> target_user
    limit 1;

    if existing_link is not null then
      raise exception 'Esse jogador já está vinculado a outra conta.';
    end if;
  end if;

  insert into public.baba_members (baba_id, user_id, role, player_id)
  values (target_baba, target_user, target_role, target_player)
  on conflict (baba_id, user_id)
  do update set
    role = case when public.baba_members.role = 'owner' then 'owner' else excluded.role end,
    player_id = excluded.player_id;

  return target_user;
end;
$$;

revoke all on function public.upsert_baba_access_by_email(uuid, text, text, uuid) from public;
grant execute on function public.upsert_baba_access_by_email(uuid, text, text, uuid) to authenticated;

-- 6) Atualiza papel e/ou jogador vinculado.
create or replace function public.update_baba_access(
  target_baba uuid,
  target_user uuid,
  target_role text,
  target_player uuid default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  baba_owner uuid;
  existing_link uuid;
begin
  if not public.is_baba_owner(target_baba) then
    raise exception 'Somente o dono pode alterar acessos.';
  end if;

  select owner_id into baba_owner from public.babas where id = target_baba;
  if baba_owner is null then raise exception 'Baba não encontrado.'; end if;

  if target_user = baba_owner then
    if target_role <> 'owner' then
      raise exception 'A função do dono só muda quando a propriedade é transferida.';
    end if;
  elsif target_role not in ('member','admin') then
    raise exception 'Permissão inválida.';
  end if;

  if not exists (
    select 1 from public.baba_members bm
    where bm.baba_id = target_baba and bm.user_id = target_user
  ) then
    raise exception 'Essa conta não possui acesso a este baba.';
  end if;

  if target_player is not null then
    if not exists (
      select 1 from public.players p
      where p.id = target_player and p.baba_id = target_baba
    ) then
      raise exception 'O jogador selecionado não pertence a este baba.';
    end if;

    select bm.user_id into existing_link
    from public.baba_members bm
    where bm.baba_id = target_baba
      and bm.player_id = target_player
      and bm.user_id <> target_user
    limit 1;

    if existing_link is not null then
      raise exception 'Esse jogador já está vinculado a outra conta.';
    end if;
  end if;

  update public.baba_members
  set role = target_role,
      player_id = target_player
  where baba_id = target_baba and user_id = target_user;
end;
$$;

revoke all on function public.update_baba_access(uuid, uuid, text, uuid) from public;
grant execute on function public.update_baba_access(uuid, uuid, text, uuid) to authenticated;

-- 7) Remove o acesso de integrante/admin. O dono não pode ser removido.
create or replace function public.remove_baba_access(
  target_baba uuid,
  target_user uuid
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_baba_owner(target_baba) then
    raise exception 'Somente o dono pode remover acessos.';
  end if;

  if exists (
    select 1 from public.babas b
    where b.id = target_baba and b.owner_id = target_user
  ) then
    raise exception 'O dono não pode ser removido. Transfira a propriedade primeiro.';
  end if;

  delete from public.baba_members
  where baba_id = target_baba and user_id = target_user;
end;
$$;

revoke all on function public.remove_baba_access(uuid, uuid) from public;
grant execute on function public.remove_baba_access(uuid, uuid) to authenticated;

commit;
