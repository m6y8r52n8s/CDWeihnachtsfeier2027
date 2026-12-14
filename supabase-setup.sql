-- Einmal im Supabase SQL Editor ausführen (neues Projekt oder dein bestehendes)

create table if not exists public.eisstock_state (
  id int primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);

alter table public.eisstock_state enable row level security;

-- Jeder mit dem Link darf lesen und schreiben (private Feier, kein Login)
create policy "eisstock lesen"     on public.eisstock_state for select using (true);
create policy "eisstock anlegen"   on public.eisstock_state for insert with check (true);
create policy "eisstock speichern" on public.eisstock_state for update using (true);

-- Live-Updates für alle Handys einschalten
alter publication supabase_realtime add table public.eisstock_state;
