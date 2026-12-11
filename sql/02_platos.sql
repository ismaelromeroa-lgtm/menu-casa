-- MÓDULO 2: PLATOS Y RECETAS
-- Pegar entero en Supabase > SQL Editor > Run.
-- Se puede ejecutar más de una vez sin estropear nada (no borra platos ya guardados).

-- 1) Platos del catálogo.
create table if not exists public.platos (
  id bigint generated always as identity primary key,
  nombre text not null check (char_length(nombre) between 1 and 80),
  para text not null default 'ambos' check (para in ('A', 'B', 'ambos')),
  categorias text[] not null default '{}',          -- deben coincidir con las de "reglas" (Pescado, Legumbre...)
  raciones numeric(4,1) not null default 2 check (raciones > 0 and raciones <= 20),  -- raciones que salen de la receta
  dias_nevera int not null default 1 check (dias_nevera between 1 and 5),           -- días que aguanta cocinado
  tiempo_min int check (tiempo_min is null or tiempo_min between 1 and 600),         -- tiempo aproximado
  electrodomesticos text[] not null default '{}',   -- nombres de la tabla "electrodomesticos"
  pasos text not null default '',                   -- un paso por línea
  notas text not null default '',
  activo boolean not null default true,             -- desactivado = no entra en el planificador
  creado timestamptz not null default now(),
  actualizado timestamptz not null default now()
);
create unique index if not exists platos_nombre_u on public.platos (lower(nombre));

-- 2) Ingredientes de cada plato (cantidades para las raciones de la receta).
create table if not exists public.plato_ingredientes (
  id bigint generated always as identity primary key,
  plato_id bigint not null references public.platos (id) on delete cascade,
  nombre text not null check (char_length(nombre) between 1 and 60),
  cantidad numeric(8,2) check (cantidad is null or cantidad > 0),   -- vacío = "al gusto"
  unidad text not null default '' check (char_length(unidad) <= 15), -- g, kg, ml, l, ud, cda, cdta...
  orden int not null default 0
);
create index if not exists plato_ingredientes_plato_i on public.plato_ingredientes (plato_id);

-- 3) Seguridad: RLS y permisos para usuarios con sesión iniciada.
alter table public.platos enable row level security;
alter table public.plato_ingredientes enable row level security;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.platos, public.plato_ingredientes to authenticated;

drop policy if exists "acceso usuarios" on public.platos;
drop policy if exists "acceso usuarios" on public.plato_ingredientes;
create policy "acceso usuarios" on public.platos for all to authenticated using (true) with check (true);
create policy "acceso usuarios" on public.plato_ingredientes for all to authenticated using (true) with check (true);
