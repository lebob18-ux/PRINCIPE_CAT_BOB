-- ========== CONSOLES SNCF ==========
-- À coller dans Supabase → SQL Editor → Run

create table if not exists public.consoles (
  id bigserial primary key,
  serie text not null check (serie in ('80','100','120')),
  repere text not null,
  symbole text not null,
  L numeric(6,2) not null,
  poids numeric(8,1) not null,
  plan text,
  notes text default '',
  created_at timestamptz default now()
);

create index if not exists consoles_serie_idx on public.consoles (serie);
create index if not exists consoles_repere_idx on public.consoles (repere);
create index if not exists consoles_symbole_idx on public.consoles (symbole);

-- Lecture publique (anon) — nécessaire pour le HTML
alter table public.consoles enable row level security;

drop policy if exists "lecture publique consoles" on public.consoles;
create policy "lecture publique consoles"
  on public.consoles for select
  to anon, authenticated
  using (true);

-- Écriture : uniquement authentifié (ou via Table Editor / service role)
drop policy if exists "insert auth consoles" on public.consoles;
create policy "insert auth consoles"
  on public.consoles for insert
  to authenticated
  with check (true);

drop policy if exists "update auth consoles" on public.consoles;
create policy "update auth consoles"
  on public.consoles for update
  to authenticated
  using (true);

-- Données initiales (idempotent)
truncate public.consoles restart identity;

insert into public.consoles (serie, repere, symbole, L, poids, plan) values
-- U 80
('80','25200','0.882.2030',3.20,65,'o25155 / o25150'),
('80','25210','0.882.2035',3.70,73,'o25155 / o25150'),
('80','25220','0.882.2040',4.00,76,'o25155 / o25150'),
('80','25230','0.882.2045',4.50,82,'o25155 / o25150'),
('80','25240','0.882.2050',3.50,71,'o25155 / o25150'),
-- U 100
('100','25270','0.882.2100',3.20,85,'o25255 / o25250'),
('100','25280','0.882.2105',3.70,92,'o25255 / o25250'),
('100','25290','0.882.2110',4.00,96,'o25255 / o25250'),
('100','25300','0.882.2115',4.50,107,'o25255 / o25250'),
('100','25310','0.882.2120',5.00,120,'o25255 / o25250'),
('100','25320','0.882.2125',5.30,128,'o25255 / o25250'),
('100','25330','0.882.2130',6.00,147,'o25255 / o25250'),
('100','25340','0.882.2135',6.75,167,'o25255 / o25250'),
-- U 120
('120','25700','0.882.1800',6.80,296,'o25700'),
('120','25710','0.882.1805',7.50,309,'o25710'),
('120','25720','0.882.1810',8.20,322,'o25720'),
('120','25730','0.882.1815',9.10,337,'o25730'),
('120','25740','0.882.1820',9.70,350,'o25740');
