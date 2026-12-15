-- Einmal im Supabase-Dashboard unter "SQL Editor" ausführen.
create table if not exists public.progress (
  user_id    uuid not null references auth.users(id) on delete cascade default auth.uid(),
  key        text not null,          -- z. B. "5m" = Tag 5, morgens (m/t/a)
  done       boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.progress enable row level security;

-- Jede Person sieht und ändert nur ihre eigenen Häkchen.
create policy "eigene Häkchen lesen"    on public.progress for select using (auth.uid() = user_id);
create policy "eigene Häkchen anlegen"  on public.progress for insert with check (auth.uid() = user_id);
create policy "eigene Häkchen ändern"   on public.progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "eigene Häkchen löschen"  on public.progress for delete using (auth.uid() = user_id);
