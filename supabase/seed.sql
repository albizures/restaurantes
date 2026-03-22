insert into public.zones (name, slug) values
  ('Zona 1', 'zona-1'),
  ('Zona 2', 'zona-2'),
  ('Zona 3', 'zona-3'),
  ('Zona 4', 'zona-4'),
  ('Zona 5', 'zona-5'),
  ('Zona 6', 'zona-6'),
  ('Zona 7', 'zona-7'),
  ('Zona 8', 'zona-8'),
  ('Zona 9', 'zona-9'),
  ('Zona 10', 'zona-10'),
  ('Zona 11', 'zona-11'),
  ('Zona 12', 'zona-12'),
  ('Zona 13', 'zona-13'),
  ('Zona 14', 'zona-14'),
  ('Zona 15', 'zona-15'),
  ('Zona 16', 'zona-16'),
  ('Zona 17', 'zona-17'),
  ('Zona 18', 'zona-18'),
  ('Zona 19', 'zona-19'),
  ('Zona 21', 'zona-21'),
  ('Zona 24', 'zona-24'),
  ('Zona 25', 'zona-25')
on conflict (slug) do nothing;

insert into public.malls (name, slug, zone_id) values
  ('Cayala', 'cayala', (select id from public.zones where slug = 'zona-16')),
  ('Portales', 'portales', (select id from public.zones where slug = 'zona-17'))
on conflict (slug) do nothing;

insert into public.tags (id, name, slug, tag_group) values
  ('1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', 'Italiana', 'italiana', 'cuisine'),
  ('2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e', 'Asiática', 'asiatica', 'cuisine'),
  ('3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f', 'Comida Rápida', 'comida-rapida', 'cuisine'),
  ('4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a', 'Cafés', 'cafes', 'cuisine'),
  ('5e6f7a8b-9c0d-1e2f-3a4b-5c6d7e8f9a0b', 'Mexicana', 'mexicana', 'cuisine'),
  ('6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c', 'Económico', 'economico', 'price'),
  ('7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d', 'Lujo', 'lujo', 'price')
on conflict (slug) do nothing;
