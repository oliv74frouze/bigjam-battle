-- Battle musicale : à coller UNE fois dans Supabase > SQL Editor > New query, puis "Run".
-- Une seule table préfixée "bigjam_battle", sans effet sur les autres tables du projet.
-- Chaque ligne = un chemin ("state", "config", "votes/<manche>/morceau/<votant>", ...) et sa valeur JSON.

create table if not exists public.bigjam_battle (
  path       text primary key,
  value      jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.bigjam_battle enable row level security;
drop policy if exists "bigjam_battle_lecture" on public.bigjam_battle;
create policy "bigjam_battle_lecture" on public.bigjam_battle for select to anon, authenticated using (true);
grant select on public.bigjam_battle to anon, authenticated;
-- Pas d'écriture directe : tout passe par la fonction ci-dessous.

create or replace function public.bigjam_battle_set(p text, v jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p is null or p !~ '^(state|config|votes|socks|proposals)(/[A-Za-z0-9_-]{1,64}){0,4}$' then
    raise exception 'chemin refusé';
  end if;
  if v is not null and length(v::text) > 100000 then
    raise exception 'valeur trop grande';
  end if;
  -- écrire un chemin remplace tout ce qu'il y avait en dessous
  delete from public.bigjam_battle where path like p || '/%';
  if v is null or v = 'null'::jsonb then
    delete from public.bigjam_battle where path = p;
  else
    insert into public.bigjam_battle(path, value, updated_at) values (p, v, now())
      on conflict (path) do update set value = excluded.value, updated_at = now();
  end if;
end $$;

create or replace function public.bigjam_battle_now()
returns double precision language sql stable as $$ select extract(epoch from now()) * 1000 $$;

revoke all on function public.bigjam_battle_set(text, jsonb) from public;
grant execute on function public.bigjam_battle_set(text, jsonb) to anon, authenticated;
grant execute on function public.bigjam_battle_now() to anon, authenticated;

-- Temps réel
alter table public.bigjam_battle replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.bigjam_battle;
exception when duplicate_object then null; end $$;
