-- Tabela za listu za nabavku
create table if not exists public.items (
  id text primary key check (char_length(id) <= 40),
  list text not null default 'docek-2027' check (char_length(list) <= 40),
  name text not null check (char_length(name) between 1 and 60),
  qty text not null default '' check (char_length(qty) <= 20),
  cat text not null default 'ostalo' check (char_length(cat) <= 20),
  added_by text not null default '' check (char_length(added_by) <= 24),
  status text not null default 'need' check (status in ('need','have','bought')),
  who text not null default '' check (char_length(who) <= 24),
  ts bigint not null default 0,
  at bigint not null default 0
);

alter table public.items enable row level security;
grant select, insert, update, delete on public.items to anon;

create policy "svi citaju"  on public.items for select to anon using (true);
create policy "svi dodaju"  on public.items for insert to anon with check (true);
create policy "svi menjaju" on public.items for update to anon using (true) with check (true);
create policy "svi brisu"   on public.items for delete to anon using (true);

-- izmene uživo
alter table public.items replica identity full;
alter publication supabase_realtime add table public.items;
