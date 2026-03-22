-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Drop existing tables to recreate them cleanly
drop table if exists public.restaurant_tags cascade;
drop table if exists public.locations cascade;
drop table if exists public.restaurants cascade;
drop table if exists public.tags cascade;
drop table if exists public.malls cascade;
drop table if exists public.zones cascade;

-- 1. Create zones table
create table public.zones (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique
);

-- 2. Create malls table
create table public.malls (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  zone_id uuid references public.zones(id) on delete set null
);

-- 3. Create tags table
create table public.tags (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  tag_group text not null -- e.g., 'cuisine', 'price'
);

-- 4. Create restaurants table
create table public.restaurants (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  description text not null
);

-- 5. Create locations table
create table public.locations (
  id uuid primary key default gen_random_uuid(),
  restaurant_id uuid not null references public.restaurants(id) on delete cascade,
  zone_id uuid references public.zones(id) on delete set null,
  mall_id uuid references public.malls(id) on delete set null,
  address text not null
);

-- 6. Create restaurant_tags (Many-to-Many)
create table public.restaurant_tags (
  restaurant_id uuid not null references public.restaurants(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  primary key (restaurant_id, tag_id)
);

-- Add indexes for better querying performance
create index idx_locations_restaurant_id on public.locations(restaurant_id);
create index idx_locations_zone_id on public.locations(zone_id);
create index idx_locations_mall_id on public.locations(mall_id);
create index idx_restaurant_tags_tag_id on public.restaurant_tags(tag_id);

-- Setup Row Level Security (RLS) policies
-- Enable RLS
alter table public.zones enable row level security;
alter table public.malls enable row level security;
alter table public.tags enable row level security;
alter table public.restaurants enable row level security;
alter table public.locations enable row level security;
alter table public.restaurant_tags enable row level security;

-- Create policies for public read access
create policy "Allow public read-only access to zones" on public.zones for select using (true);
create policy "Allow public read-only access to malls" on public.malls for select using (true);
create policy "Allow public read-only access to tags" on public.tags for select using (true);
create policy "Allow public read-only access to restaurants" on public.restaurants for select using (true);
create policy "Allow public read-only access to locations" on public.locations for select using (true);
create policy "Allow public read-only access to restaurant_tags" on public.restaurant_tags for select using (true);

--------------------------------------------------------------------------------
-- SEED DATA
--------------------------------------------------------------------------------

-- Zones
insert into public.zones (id, name, slug) values
  ('d888f7b7-5db1-4b13-a4c3-1f1c7d24a1b0', 'Zona Norte', 'zona-norte'),
  ('b73e8a4a-7b3c-43f1-bd12-8e1c6a2b5b3c', 'Centro', 'centro'),
  ('a9b8c7d6-e5f4-3210-b9a8-c7d6e5f4b3a2', 'Zona Sur', 'zona-sur');

-- Malls
insert into public.malls (id, name, slug, zone_id) values
  ('f1a2b3c4-d5e6-7f8a-9b0c-1d2e3f4a5b6c', 'Plaza Norte', 'plaza-norte', 'd888f7b7-5db1-4b13-a4c3-1f1c7d24a1b0'),
  ('e1f2a3b4-c5d6-e7f8-a9b0-c1d2e3f4a5b6', 'Centro Comercial Ciudad', 'cc-ciudad', 'b73e8a4a-7b3c-43f1-bd12-8e1c6a2b5b3c'),
  ('d1c2b3a4-e5f6-a7b8-c9d0-e1f2a3b4c5d6', 'Mall del Sur', 'mall-del-sur', 'a9b8c7d6-e5f4-3210-b9a8-c7d6e5f4b3a2');

-- Tags
insert into public.tags (id, name, slug, tag_group) values
  ('1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', 'Italiana', 'italiana', 'cuisine'),
  ('2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e', 'Asiática', 'asiatica', 'cuisine'),
  ('3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f', 'Comida Rápida', 'comida-rapida', 'cuisine'),
  ('4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a', 'Cafés', 'cafes', 'cuisine'),
  ('5e6f7a8b-9c0d-1e2f-3a4b-5c6d7e8f9a0b', 'Mexicana', 'mexicana', 'cuisine'),
  ('6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c', 'Económico', 'economico', 'price'),
  ('7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d', 'Lujo', 'lujo', 'price');

-- Restaurants
insert into public.restaurants (id, name, slug, description) values
  ('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', 'La Trattoria del Centro', 'la-trattoria-del-centro', 'Auténtica comida italiana en el corazón de la ciudad. Pastas frescas y pizzas a la leña.'),
  ('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f', 'Sushi Master', 'sushi-master', 'El mejor sushi y comida asiática de la ciudad, con ingredientes frescos todos los días.'),
  ('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a', 'Burger Joint', 'burger-joint', 'Hamburguesas clásicas y comida rápida con ingredientes de alta calidad.'),
  ('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b', 'Café de la Esquina', 'cafe-de-la-esquina', 'Un lugar acogedor para disfrutar de un buen café, postres y reuniones tranquilas.'),
  ('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c', 'El Rey del Taco', 'el-rey-del-taco', 'Tacos, burritos y antojitos mexicanos deliciosos y a buen precio.');

-- Restaurant Locations
insert into public.locations (restaurant_id, zone_id, mall_id, address) values
  -- La Trattoria del Centro
  ('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', 'b73e8a4a-7b3c-43f1-bd12-8e1c6a2b5b3c', null, 'Av. Principal 123'),
  -- Sushi Master (Plaza Norte)
  ('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f', 'd888f7b7-5db1-4b13-a4c3-1f1c7d24a1b0', 'f1a2b3c4-d5e6-7f8a-9b0c-1d2e3f4a5b6c', 'Plaza Norte, Local 45'),
  -- Sushi Master (Mall del Sur)
  ('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f', 'a9b8c7d6-e5f4-3210-b9a8-c7d6e5f4b3a2', 'd1c2b3a4-e5f6-a7b8-c9d0-e1f2a3b4c5d6', 'Mall del Sur, Nivel 2'),
  -- Burger Joint
  ('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a', 'b73e8a4a-7b3c-43f1-bd12-8e1c6a2b5b3c', 'e1f2a3b4-c5d6-e7f8-a9b0-c1d2e3f4a5b6', 'CC Ciudad, Feria de Comida'),
  -- Café de la Esquina
  ('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b', 'd888f7b7-5db1-4b13-a4c3-1f1c7d24a1b0', null, 'Calle Secundaria 456'),
  -- El Rey del Taco
  ('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c', 'a9b8c7d6-e5f4-3210-b9a8-c7d6e5f4b3a2', null, 'Av. del Sol 789');

-- Restaurant Tags
insert into public.restaurant_tags (restaurant_id, tag_id) values
  -- La Trattoria del Centro: Italiana, Lujo
  ('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d'),
  ('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', '7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d'),
  -- Sushi Master: Asiática
  ('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f', '2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e'),
  -- Burger Joint: Comida Rápida, Económico
  ('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a', '3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f'),
  ('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a', '6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c'),
  -- Café de la Esquina: Cafés, Económico
  ('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b', '4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a'),
  ('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b', '6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c'),
  -- El Rey del Taco: Mexicana, Económico
  ('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c', '5e6f7a8b-9c0d-1e2f-3a4b-5c6d7e8f9a0b'),
  ('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c', '6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c');
