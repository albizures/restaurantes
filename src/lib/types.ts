import { z } from "zod";

export const zoneSchema = z.object({
  id: z.string(),
  name: z.string(),
  slug: z.string(),
});
export type Zone = z.infer<typeof zoneSchema>;

export const mallSchema = z.object({
  id: z.string(),
  name: z.string(),
  slug: z.string(),
  zone_id: z.string(),
});
export type Mall = z.infer<typeof mallSchema>;

export const tagSchema = z.object({
  id: z.string(),
  name: z.string(),
  slug: z.string(),
  tag_group: z.string(),
});
export type Tag = z.infer<typeof tagSchema>;

export const locationSchema = z.object({
  id: z.string(),
  restaurant_id: z.string(),
  zone_id: z.string().nullable(),
  mall_id: z.string().nullable(),
  address: z.string(),
});
export type Location = z.infer<typeof locationSchema>;

export type Restaurant = {
  id: string;
  name: string;
  slug: string;
  description: string;
  tags: Tag[];
  locations: Location[];
};

export const restaurantSchema = z
  .object({
    id: z.string(),
    name: z.string(),
    slug: z.string(),
    description: z.string(),
    restaurant_tags: z.object({
      tags: z.array(tagSchema),
    }),
    locations: z.array(locationSchema),
  })
  .transform((data): Restaurant => {
    return {
      id: data.id,
      name: data.name,
      slug: data.slug,
      description: data.description,
      tags: data.restaurant_tags.tags,
      locations: data.locations,
    };
  });
