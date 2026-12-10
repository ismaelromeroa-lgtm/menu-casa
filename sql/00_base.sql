-- MÓDULO 0: tabla de prueba para comprobar la sincronización.
-- Pegar entera en Supabase > SQL Editor > Run.

create table if not exists public.notas_prueba (
  id bigint generated always as identity primary key,
  texto text not null check (char_length(texto) between 1 and 300),
  autor_email text default (auth.jwt() ->> 'email'),
  creada timestamptz not null default now()
);

alter table public.notas_prueba enable row level security;

-- Solo usuarios con sesión iniciada pueden leer, crear y borrar.
create policy "leer notas" on public.notas_prueba
  for select to authenticated using (true);
create policy "crear notas" on public.notas_prueba
  for insert to authenticated with check (true);
create policy "borrar notas" on public.notas_prueba
  for delete to authenticated using (true);
