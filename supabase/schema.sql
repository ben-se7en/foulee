-- Foulée : schéma Supabase (à coller une fois dans SQL Editor › New query › Run)
-- Chaque utilisateur ne voit que ses propres séances (Row Level Security).

create table if not exists public.activities (
  user_id    uuid        not null default auth.uid() references auth.users on delete cascade,
  id         text        not null,
  start_at   timestamptz not null,
  sport      text        not null,
  name       text,
  meta       jsonb,
  updated_at timestamptz not null default now(),
  deleted    boolean     not null default false,
  primary key (user_id, id)
);
alter table public.activities enable row level security;
drop policy if exists "activities: own rows" on public.activities;
create policy "activities: own rows" on public.activities
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create table if not exists public.settings (
  user_id    uuid        primary key default auth.uid() references auth.users on delete cascade,
  data       jsonb       not null,
  updated_at timestamptz not null default now()
);
alter table public.settings enable row level security;
drop policy if exists "settings: own row" on public.settings;
create policy "settings: own row" on public.settings
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Fichiers des séances (flux GPS / FC / altitude compressés), rangés par utilisateur
insert into storage.buckets (id, name, public)
values ('activities', 'activities', false)
on conflict (id) do nothing;

drop policy if exists "activities files: own folder" on storage.objects;
create policy "activities files: own folder" on storage.objects
  for all to authenticated
  using (bucket_id = 'activities' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'activities' and (storage.foldername(name))[1] = auth.uid()::text);

-- Les projets Supabase récents n'exposent plus automatiquement les nouvelles tables :
-- on donne explicitement l'accès aux utilisateurs connectés (les règles RLS ci-dessus s'appliquent toujours).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.activities to authenticated;
grant select, insert, update, delete on public.settings to authenticated;
