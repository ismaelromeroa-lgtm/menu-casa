-- MÓDULO 1: AJUSTES
-- Pegar entero en Supabase > SQL Editor > Run.
-- Se puede ejecutar más de una vez sin estropear nada (no borra ajustes ya guardados).

-- 1) Limpieza: la tabla de prueba del módulo 0 ya no hace falta.
drop table if exists public.notas_prueba;

-- 2) Ajustes generales (clave -> valor). Una fila por ajuste.
create table if not exists public.ajustes (
  clave text primary key check (char_length(clave) between 1 and 60),
  valor jsonb not null,
  actualizado timestamptz not null default now()
);

-- 3) Electrodomésticos (se marcan como disponibles o no).
create table if not exists public.electrodomesticos (
  id bigint generated always as identity primary key,
  nombre text not null check (char_length(nombre) between 1 and 60),
  disponible boolean not null default true,
  creado timestamptz not null default now()
);
create unique index if not exists electrodomesticos_nombre_u on public.electrodomesticos (lower(nombre));

-- 4) Básicos que siempre hay en casa (no salen en la lista de la compra).
create table if not exists public.basicos (
  id bigint generated always as identity primary key,
  nombre text not null check (char_length(nombre) between 1 and 60),
  creado timestamptz not null default now()
);
create unique index if not exists basicos_nombre_u on public.basicos (lower(nombre));

-- 5) Reglas por categoría: "pescado mínimo 2 veces por semana", etc.
create table if not exists public.reglas (
  id bigint generated always as identity primary key,
  categoria text not null check (char_length(categoria) between 1 and 40),
  tipo text not null check (tipo in ('min', 'max')),
  veces int not null check (veces between 0 and 14),
  creado timestamptz not null default now()
);
create unique index if not exists reglas_cat_tipo_u on public.reglas (lower(categoria), tipo);

-- 6) Seguridad: activar RLS y dar permiso a los usuarios con sesión iniciada.
alter table public.ajustes enable row level security;
alter table public.electrodomesticos enable row level security;
alter table public.basicos enable row level security;
alter table public.reglas enable row level security;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.ajustes, public.electrodomesticos, public.basicos, public.reglas to authenticated;

drop policy if exists "acceso usuarios" on public.ajustes;
drop policy if exists "acceso usuarios" on public.electrodomesticos;
drop policy if exists "acceso usuarios" on public.basicos;
drop policy if exists "acceso usuarios" on public.reglas;
create policy "acceso usuarios" on public.ajustes for all to authenticated using (true) with check (true);
create policy "acceso usuarios" on public.electrodomesticos for all to authenticated using (true) with check (true);
create policy "acceso usuarios" on public.basicos for all to authenticated using (true) with check (true);
create policy "acceso usuarios" on public.reglas for all to authenticated using (true) with check (true);

-- 7) Valores iniciales (genéricos; se cambian desde la app). No pisa lo ya guardado.
insert into public.ajustes (clave, valor) values
  ('personas',              '{"A": "Persona A", "B": "Persona B"}'),
  ('raciones',              '{"A": 1, "B": 1}'),
  ('dias',                  '["lun", "mar", "mie", "jue", "vie"]'),
  ('comidas',               '["comida", "cena"]'),
  ('max_dias_nevera',       '5'),
  ('max_veces_mismo_plato', '3'),
  ('semanas_sin_repetir',   '2')
on conflict (clave) do nothing;

insert into public.electrodomesticos (nombre, disponible) values
  ('Vitrocerámica o inducción', true),
  ('Horno', true),
  ('Microondas', true),
  ('Freidora de aire', false),
  ('Olla rápida', false),
  ('Robot de cocina', false),
  ('Batidora', true)
on conflict do nothing;

insert into public.basicos (nombre) values
  ('Sal'), ('Pimienta'), ('Aceite de oliva'), ('Vinagre'), ('Azúcar'),
  ('Harina'), ('Pimentón'), ('Orégano'), ('Comino')
on conflict do nothing;

insert into public.reglas (categoria, tipo, veces) values
  ('Pescado', 'min', 2),
  ('Legumbre', 'min', 2),
  ('Carne roja', 'max', 2)
on conflict do nothing;
