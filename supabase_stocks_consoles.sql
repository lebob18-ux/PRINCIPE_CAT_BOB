-- Stocks consoles : plusieurs lieux par repère
create table if not exists public.stocks_consoles (
  id bigserial primary key,
  repere text not null,
  serie text,
  lieu text not null,
  quantite integer not null default 0 check (quantite >= 0),
  notes text,
  updated_at timestamptz not null default now()
);

create index if not exists stocks_consoles_repere_idx on public.stocks_consoles (repere);
create index if not exists stocks_consoles_lieu_idx on public.stocks_consoles (lieu);

-- Mise à jour auto de updated_at
create or replace function public.stocks_consoles_set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_stocks_consoles_updated on public.stocks_consoles;
create trigger trg_stocks_consoles_updated
  before update on public.stocks_consoles
  for each row execute function public.stocks_consoles_set_updated_at();

-- RLS (à adapter selon ta sécu)
alter table public.stocks_consoles enable row level security;

drop policy if exists "stocks_consoles_select" on public.stocks_consoles;
drop policy if exists "stocks_consoles_insert" on public.stocks_consoles;
drop policy if exists "stocks_consoles_update" on public.stocks_consoles;
drop policy if exists "stocks_consoles_delete" on public.stocks_consoles;

create policy "stocks_consoles_select" on public.stocks_consoles
  for select to anon, authenticated using (true);
create policy "stocks_consoles_insert" on public.stocks_consoles
  for insert to anon, authenticated with check (true);
create policy "stocks_consoles_update" on public.stocks_consoles
  for update to anon, authenticated using (true) with check (true);
create policy "stocks_consoles_delete" on public.stocks_consoles
  for delete to anon, authenticated using (true);

-- Exemples (optionnel, à supprimer si tu ne veux pas de démo)
-- insert into public.stocks_consoles (repere, serie, lieu, quantite, notes) values
--   ('25200', '80', 'Dépôt A', 4, null),
--   ('25200', '80', 'Chantier X', 1, 'réservé');
