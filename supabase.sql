-- Tabla de búsquedas compartidas, anónimas.
-- Pégalo en Supabase > SQL Editor > New query > Run.
create table if not exists public.busquedas (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  area text not null check (area ~ '^(z[0-9A-Z]{2}|b[0-9]{1,2})$'),  -- zona oficial (z05) o barrio (b12)
  k smallint not null check (k between 0 and 167),                    -- hora de la semana: lunes 0h = 0
  min smallint not null check (min between 0 and 180),                -- minutos buscando
  res text not null check (res in ('verde','azul','cyd','parking','nada'))
);

alter table public.busquedas enable row level security;

-- Los proyectos nuevos no dan permisos a la web por defecto: solo leer y añadir.
grant select, insert on public.busquedas to anon;

-- Cualquiera puede añadir una búsqueda y leer todas. Nadie puede editar ni borrar
-- desde la web (solo tú, desde el panel de Supabase).
drop policy if exists "anon inserta" on public.busquedas;
create policy "anon inserta" on public.busquedas for insert to anon with check (true);
drop policy if exists "anon lee" on public.busquedas;
create policy "anon lee" on public.busquedas for select to anon using (true);

create index if not exists busquedas_area_k on public.busquedas (area, k);
