export type Zone = {
  id: string;
  name: string;
  slug: string;
};

export type Mall = {
  id: string;
  name: string;
  slug: string;
  zone_id: string;
};

export type Tag = {
  id: string;
  name: string;
  slug: string;
  tag_group: string;
};

export type Location = {
  id: string;
  restaurant_id: string;
  zone_id: string | null;
  mall_id: string | null;
  address: string;
};

export type Restaurant = {
  id: string;
  name: string;
  slug: string;
  description: string;
  tags: Tag[];
  locations: Location[];
};

export const MOCK_ZONES: Zone[] = [
  { id: "z1", name: "Zona Norte", slug: "zona-norte" },
  { id: "z2", name: "Centro", slug: "centro" },
  { id: "z3", name: "Zona Sur", slug: "zona-sur" },
];

export const MOCK_MALLS: Mall[] = [
  { id: "m1", name: "Plaza Norte", slug: "plaza-norte", zone_id: "z1" },
  {
    id: "m2",
    name: "Centro Comercial Ciudad",
    slug: "cc-ciudad",
    zone_id: "z2",
  },
  { id: "m3", name: "Mall del Sur", slug: "mall-del-sur", zone_id: "z3" },
];

export const MOCK_TAGS: Tag[] = [
  { id: "t1", name: "Italiana", slug: "italiana", tag_group: "cuisine" },
  { id: "t2", name: "Asiática", slug: "asiatica", tag_group: "cuisine" },
  {
    id: "t3",
    name: "Comida Rápida",
    slug: "comida-rapida",
    tag_group: "cuisine",
  },
  { id: "t4", name: "Cafés", slug: "cafes", tag_group: "cuisine" },
  { id: "t5", name: "Mexicana", slug: "mexicana", tag_group: "cuisine" },
  { id: "t6", name: "Económico", slug: "economico", tag_group: "price" },
  { id: "t7", name: "Lujo", slug: "lujo", tag_group: "price" },
];

export const MOCK_RESTAURANTS: Restaurant[] = [
  {
    id: "r1",
    name: "La Trattoria del Centro",
    slug: "la-trattoria-del-centro",
    description:
      "Auténtica comida italiana en el corazón de la ciudad. Pastas frescas y pizzas a la leña.",
    tags: [MOCK_TAGS[0], MOCK_TAGS[6]],
    locations: [
      {
        id: "l1",
        restaurant_id: "r1",
        zone_id: "z2",
        mall_id: null,
        address: "Av. Principal 123",
      },
    ],
  },
  {
    id: "r2",
    name: "Sushi Master",
    slug: "sushi-master",
    description:
      "El mejor sushi y comida asiática de la ciudad, con ingredientes frescos todos los días.",
    tags: [MOCK_TAGS[1]],
    locations: [
      {
        id: "l2",
        restaurant_id: "r2",
        zone_id: "z1",
        mall_id: "m1",
        address: "Plaza Norte, Local 45",
      },
      {
        id: "l3",
        restaurant_id: "r2",
        zone_id: "z3",
        mall_id: "m3",
        address: "Mall del Sur, Nivel 2",
      },
    ],
  },
  {
    id: "r3",
    name: "Burger Joint",
    slug: "burger-joint",
    description:
      "Hamburguesas clásicas y comida rápida con ingredientes de alta calidad.",
    tags: [MOCK_TAGS[2], MOCK_TAGS[5]],
    locations: [
      {
        id: "l4",
        restaurant_id: "r3",
        zone_id: "z2",
        mall_id: "m2",
        address: "CC Ciudad, Feria de Comida",
      },
    ],
  },
  {
    id: "r4",
    name: "Café de la Esquina",
    slug: "cafe-de-la-esquina",
    description:
      "Un lugar acogedor para disfrutar de un buen café, postres y reuniones tranquilas.",
    tags: [MOCK_TAGS[3], MOCK_TAGS[5]],
    locations: [
      {
        id: "l5",
        restaurant_id: "r4",
        zone_id: "z1",
        mall_id: null,
        address: "Calle Secundaria 456",
      },
    ],
  },
  {
    id: "r5",
    name: "El Rey del Taco",
    slug: "el-rey-del-taco",
    description:
      "Tacos, burritos y antojitos mexicanos deliciosos y a buen precio.",
    tags: [MOCK_TAGS[4], MOCK_TAGS[5]],
    locations: [
      {
        id: "l6",
        restaurant_id: "r5",
        zone_id: "z3",
        mall_id: null,
        address: "Av. del Sol 789",
      },
    ],
  },
];
